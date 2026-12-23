#!/usr/bin/env bash
# Runs Hugo in a container (Docker or Podman); no local Hugo needed.
# Bash counterpart of run.ps1, for Linux, macOS, WSL and Git Bash: keep both in step.
#   ./run.sh                   live preview on http://localhost:1313/
#   ./run.sh --build           one-shot build into an emptied public/, same command as CI
#   ./run.sh --engine podman   use a specific engine
set -euo pipefail

die() { echo "$1" >&2; exit 1; }

build=false
engine=
while [ $# -gt 0 ]; do
  case $1 in
    --build) build=true; shift ;;
    --engine)
      case ${2:-} in docker|podman) engine=$2; shift 2 ;; *) die '--engine must be docker or podman.' ;; esac ;;
    *) die "Unknown option: $1" ;;
  esac
done

if [ -z "$engine" ]; then
  for candidate in docker podman; do
    if command -v "$candidate" >/dev/null 2>&1; then engine=$candidate; break; fi
  done
  [ -n "$engine" ] || die 'Neither docker nor podman was found on the PATH.'
fi

root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

# .env is the single source for the Hugo version, shared with CI.
version=$(sed -n 's/^HUGO_VERSION=//p' "$root/.env" | tr -d '[:space:]')
[ -n "$version" ] || die 'HUGO_VERSION is missing from .env.'
image="ghcr.io/gohugoio/hugo:v$version"

tty=true
[ -t 0 ] && [ -t 1 ] || tty=false

# Run as the current user, who owns the repo: Git refuses to read it otherwise,
# and files in public/ would belong to someone else. In a rootless engine, that is root.
user="$(id -u):$(id -g)"
engine_info=$("$engine" info 2>/dev/null || true)
if grep -qE '^ *rootless(: true)?$' <<< "$engine_info"; then
  user=0:0
fi
user_args=(--user "$user")

# Git Bash: pass Windows paths, stop it rewriting container paths, and skip the
# TTY, which docker.exe does not recognise in mintty. The image's own user fits.
case $(uname -s) in
  MINGW*|MSYS*)
    root=$(cygpath -m "$root")
    export MSYS_NO_PATHCONV=1
    user_args=()
    tty=false ;;
esac

# SELinux (e.g. Fedora) would block the mounts; other systems ignore the option.
run_args=(run --rm --security-opt label=disable ${user_args[@]+"${user_args[@]}"} -v "$root:/project")

# In a worktree, .git is a file with a host path to the main repo's Git data.
# Mount that data at /git, and a .git file that points there.
if [ -f "$root/.git" ]; then
  git_dir=$(git -C "$root" rev-parse --path-format=absolute --git-dir)
  common_dir=$(git -C "$root" rev-parse --path-format=absolute --git-common-dir)
  echo "gitdir: /git${git_dir#"$common_dir"}" > "$git_dir/container-gitdir"
  run_args+=(-v "$common_dir:/git:ro" -v "$git_dir/container-gitdir:/project/.git:ro")
fi

if $build; then
  exec "$engine" "${run_args[@]}" "$image" build --minify --cleanDestinationDir
fi

if $tty; then run_args+=(-it); fi
exec "$engine" "${run_args[@]}" -p 127.0.0.1:1313:1313 "$image" \
  server --bind=0.0.0.0 --renderToMemory --buildDrafts --poll 700ms
