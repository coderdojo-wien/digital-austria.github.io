# AGENTS.md

## Project

Website of digital.austria – Verein zur Förderung der Informationstechnologie, live at https://digital-austria.at. The association runs CoderDojo Wien and CoderDojo Tulln, and the site addresses kids and teens, parents, mentors, schools and sponsors.

The site is in German (`de-at`).

## Tech stack

- **Hugo** builds the site. Its version is set in `.env`, for local builds and CI alike.
- **Container runtime:** Docker or Podman runs Hugo locally, through `run.sh` or `run.ps1`, with the official image `ghcr.io/gohugoio/hugo`. Use these scripts instead of installing Hugo. They pick Docker first when both are installed.
- **PaperMod** is the theme, pinned as a Git submodule in `themes/PaperMod`. Its current master needs a minimum Hugo version, so check that before upgrading either one. Upgrades are their own change.
- **GitHub** hosts the source, issues and CI in the public repo `coderdojo-wien/digital-austria.github.io`. It runs the workflows in `.github/workflows/`: `checks.yml` checks pull requests, `gh-pages.yml` runs the same checks on `main` and publishes it.
- **GitHub Pages** serves the site from the `gh-pages` branch of the same repo, with the custom domain from `static/CNAME`. CI replaces the branch after each merge to `main`, once the checks pass.

## Commands

Run from the repo root. Commands are shown for `run.sh`; in PowerShell use `run.ps1` with `-Build` and `-Engine`.

- `./run.sh`: live preview on http://localhost:1313/, drafts included. It runs until stopped, so start it in the background.
- `./run.sh --build`: one-shot build into an emptied `public/`, same command as CI. Use this to verify a change.
- `--engine docker|podman`: choose the engine, for either command.
- Check the internal links of that build, same command as CI. It reads `lychee.toml`:

  ```bash
  . ./.env && docker run --rm -v "$PWD:/project:ro" -w /project lycheeverse/lychee:${LYCHEE_VERSION} public
  ```

  With Podman, replace `docker` with `podman`.
- `pre-commit run`: check staged files. Add `--all-files` to check the whole repo.

Once per clone or worktree: `git submodule update --init` (fetches the theme).
Once per clone: `git config submodule.recurse true` (the theme follows when you switch branches or pull).
Once per clone: `uv tool install pre-commit --with pre-commit-uv`, then `pre-commit install --install-hooks`.

The scripts also work in a `git worktree`: they mount the main repo's Git data, which `enableGitInfo` needs. Keep `run.sh` and `run.ps1` in step.

Agents may run the preview, the build, the link check and pre-commit without asking. They never:

- edit or push to `gh-pages`
- edit or commit generated output (`public/`, `resources/_gen/`)
- change the theme submodule `themes/PaperMod`, neither its files nor its version

## Where to change things

- **Theme:** override its files under the same path in `layouts/` or `assets/`, such as `layouts/_partials/` and `assets/css/extended/`.
- **Events:** edit `data/events.json`. The home page renders it through `layouts/_partials/events.html`. It leaves out events that were over when the site was built.
- **Mentors:** edit `data/mentors.json`. The about page renders it through `layouts/_shortcodes/mentors.html`.
- **Home page:** buttons and dojo logos are `params.profileMode` in `config.yaml`; the layout is `layouts/_partials/index_profile.html`.
- **Menus:** `menu.main` in `config.yaml`.
- **Cookie banner:** `layouts/_partials/cookie-consent.html`. It is commented out in `extend_head.html` on purpose. Don't re-enable it without explicit instruction.

## Content rules

Read [docs/agents/content.md](docs/agents/content.md) before you change or move a page, an image or a template: it says where images go and how to write titles, descriptions and links.

- This repo is public, and so is everything the build produces. Keep personal details of kids, parents and mentors out of the repo, its commits, pull requests and issues, unless they are approved for the website.
- A photo in which a child can be recognised needs the written consent of the parents or guardians for publication on this website. Add one only when the maintainer confirms that consent.
- Use only facts found in this repo or given by the maintainer. Ask when a date, place, partner, figure or name is missing.
- Change the legal pages (`content/page/imprint/`) only when asked.
- Downloads for a page, such as workshop handouts, go in its page folder next to `index.md`.

## Definition of done

- The build succeeds: `./run.sh --build`.
- The link check on that build passes.
- Hooks pass.
- The work is committed as described in the [Git workflow](#git-workflow).

## Git workflow

GitHub Flow. `main` is protected and always deployable: merging to it publishes https://digital-austria.at.

1. Branch from an up-to-date `main`, named as below. One branch per change, and one agent per branch.
2. Commit on the branch.
3. Only when asked, push and open a pull request to `main` with `gh pr create`. CI must pass.
4. A human merges. Delete the branch afterwards.

When a skill says "commit to the current branch", that means this feature branch, never `main`.

Leave pushing to the maintainer: they review commits locally and might amend or rewrite them before pushing. Check `git log` and `git status` first when adding commits to a branch they may have reviewed or changed locally.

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

## Coding standards

Read [CODING_STANDARDS.md](CODING_STANDARDS.md) before you write or change an ADR, commit an incompatible change, or tag a release.

## Checks

The `pre-commit` hooks check staged files and the commit message; [README.md](README.md#checks) lists them. Never bypass a hook with `--no-verify`; fix the cause.

`.github/workflows/checks.yml` runs the hooks, the build and the link check on every pull request. When you rename one of its jobs, the maintainer must update the required checks in the branch protection rule.

## Commit convention

This repository enforces its commit convention with commitlint.

- Read the rules before committing: `npx commitlint --print-config json`
- Validate a message before using it: `printf '%s' "<message>" | npx commitlint`
  (exit 0 = valid)
- If the commit-msg hook rejects a commit, fix the rules named in brackets
  (e.g. `[subject-case]`) and retry.

## Agent skills

### Issue tracker

Issues and specs live in this repo's GitHub Issues, via the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

The five default triage roles, each label named after its role. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: root `GLOSSARY.md` + `docs/adr/`. ADRs use the MADR templates in `docs/adr/`. See `docs/agents/domain.md`.
