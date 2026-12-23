# AGENTS.md

## Overview

Source of the website for "digital.austria – Verein zur Förderung der Informationstechnologie" (<https://digital-austria.at>). Site content is in German (de-at).

## Stack

- Hugo (extended); the version is pinned in `.env` (`HUGO_VERSION`) and used by CI
- Theme [PaperMod](https://github.com/adityatelange/hugo-PaperMod) as a Git submodule in `themes/PaperMod`. **Do not modify it**; override files in `layouts/` instead
- Custom partials in `layouts/_partials/` and shortcodes in `layouts/_shortcodes/`. The cookie consent banner (`cookie-consent.html`) is currently commented out in `extend_head.html`

## Layout

- `content/`: pages and posts (`posts/`, `dojos/`, `infos/`, `page/`, `projects/`)
- `data/events.json`, `data/mentors.json`: data rendered by partials
- `static/`: images, documents, favicons, `CNAME`
- `config.yaml`: site configuration

## Local development

    git submodule update --init      # theme at the committed version; it must match the pinned Hugo
    docker compose up                # http://localhost:1313/

Without Compose:

    . ./.env
    docker run -it --rm -p 1313:1313 -v "$PWD":/project \
      ghcr.io/gohugoio/hugo:v${HUGO_VERSION} server --bind 0.0.0.0 --buildDrafts

The official image is the extended edition and its entrypoint is `hugo`, so pass only the arguments.

`--bind 0.0.0.0` is required inside a container (`-b` is `--baseURL`, not `--bind`); without it the server isn't reachable from the host or Windows. A local Hugo works too: `hugo server --buildDrafts`, using the version from `.env`.

In a `git worktree`, `.git` is a file pointing outside the mount and `enableGitInfo` fails in the container; also mount the main repo's `.git` at its host path.

`public/` and `resources/_gen/` are generated; never commit them.

## Git workflow

GitHub Flow. `main` is protected and always deployable: merging to it publishes https://digital-austria.at.

1. Branch from an up-to-date `main`, with a short descriptive name. One branch per change, and one agent per branch.
2. Commit on the branch.
3. When asked, push and open a pull request to `main` with `gh pr create`. CI must pass.
4. A human merges. Delete the branch afterwards.

When a skill says "commit to the current branch", that means this feature branch, never `main`.

Leave pushing to the maintainer: they review commits locally and might amend or rewrite them before pushing. Push only when asked, and check `git log` and `git status` first when adding commits to a branch they may have reviewed or changed locally.

A change beyond the issue's scope (e.g. to another page) goes in its own commit on the same branch, one per page, without the issue's number.

Name branches `<prefix>/<issue-number>-<short-kebab-description>` (omit the number when there's no issue), e.g. `content/12-xmas-workshop`.

| Prefix | Use for |
| --- | --- |
| `content/` | Page texts, events, images |
| `feature/` | New functionality |
| `fix/` | Bug fixes |
| `refactor/` | Behaviour-preserving code changes |
| `docs/` | Documentation only |
| `chore/` | Tooling, dependencies, CI, config |
| `prototype/` | Throwaway prototypes; never merged |

## Definition of done

- The build succeeds: `hugo --minify` with the Hugo version from `.env`, same command as CI.
- Hooks pass.
- The work is committed on a feature branch, not on `main`.

## Deployment

[.github/workflows/gh-pages.yml](.github/workflows/gh-pages.yml) builds on every push and PR (`hugo --minify`). Only changes merged into `main` deploy, to the `gh-pages` branch (GitHub Pages, custom domain through `static/CNAME`).

## Coding standards

Read [CODING_STANDARDS.md](CODING_STANDARDS.md) before you write or change an ADR, commit an incompatible change, or tag a release.

## Checks

`pre-commit` runs gitleaks, markdownlint, actionlint and file checks (YAML, JSON, merge conflicts, files over 5 MB) on staged files, and commitlint on the commit message. Run `uv tool install pre-commit` once, then `pre-commit install --install-hooks` once per clone. Never bypass a hook with `--no-verify`; fix the cause.

CI runs the same hooks on all files, plus gitleaks on the full history.

## Commit convention

This repository enforces its commit convention with commitlint.

- Read the rules before committing: `npx commitlint --print-config json`
- Validate a message before using it: `printf '%s' "<message>" | npx commitlint`
  (exit 0 = valid)
- If the commit-msg hook rejects a commit, fix the rules named in brackets
  (e.g. `[subject-case]`) and retry. Never use `git commit --no-verify`.

## Agent skills

### Issue tracker

Issues and specs live in this repo's GitHub Issues, via the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

The five default triage roles, each label named after its role. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: root `GLOSSARY.md` + `docs/adr/`. ADRs use the MADR templates in `docs/adr/`. See `docs/agents/domain.md`.
