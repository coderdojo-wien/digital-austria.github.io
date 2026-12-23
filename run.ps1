# Runs Hugo in a container (Docker or Podman); no local Hugo needed.
# Counterpart of run.sh for PowerShell on Windows: keep both in step.
#   ./run.ps1                  live preview on http://localhost:1313/
#   ./run.ps1 -Build           one-shot build into an emptied public/, same command as CI
#   ./run.ps1 -Engine podman   use a specific engine
[CmdletBinding()] # Rejects unknown options
param(
    [switch]$Build,
    [ValidateSet('docker', 'podman')]
    [string]$Engine
)

if (-not $Engine) {
    $Engine = 'docker', 'podman' |
        Where-Object { Get-Command $_ -ErrorAction SilentlyContinue } |
        Select-Object -First 1
    if (-not $Engine) { throw 'Neither docker nor podman was found on the PATH.' }
}

# .env is the single source for the Hugo version, shared with CI.
$match = Select-String -Path "$PSScriptRoot/.env" -Pattern '^HUGO_VERSION=(.+)$'
if (-not $match) { throw 'HUGO_VERSION is missing from .env.' }
$image = "ghcr.io/gohugoio/hugo:v$($match.Matches[0].Groups[1].Value.Trim())"

$runArgs = @('run', '--rm', '-v', "${PSScriptRoot}:/project")

# In a worktree, .git is a file with a host path to the main repo's Git data.
# Mount that data at /git, and a .git file that points there.
if (Test-Path "$PSScriptRoot/.git" -PathType Leaf) {
    $gitDir = git -C $PSScriptRoot rev-parse --path-format=absolute --git-dir
    $commonDir = git -C $PSScriptRoot rev-parse --path-format=absolute --git-common-dir
    if (-not $gitDir -or -not $commonDir) { throw 'Git could not read this worktree.' }
    [IO.File]::WriteAllText("$gitDir/container-gitdir", "gitdir: /git$($gitDir.Substring($commonDir.Length))`n")
    $runArgs += '-v', "${commonDir}:/git:ro", '-v', "$gitDir/container-gitdir:/project/.git:ro"
}

if ($Build) {
    & $Engine @runArgs $image build --minify --cleanDestinationDir
} else {
    # A TTY is only available in an interactive terminal, not when an agent runs this.
    if (-not ([Console]::IsInputRedirected -or [Console]::IsOutputRedirected)) { $runArgs += '-it' }
    & $Engine @runArgs -p 127.0.0.1:1313:1313 $image `
        server --bind=0.0.0.0 --renderToMemory --buildDrafts --poll 700ms
}
exit $LASTEXITCODE
