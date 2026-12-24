# AGENTS.md

## Project

Website of digital.austria – Verein zur Förderung der Informationstechnologie, live at https://digital-austria.at. The association runs CoderDojo Wien and CoderDojo Tulln, and the site addresses kids and teens, parents, mentors, schools and sponsors.

The site is in German (`de-at`).

## Tech stack

- **Hugo** builds the site. Its version is set in `.env`, for local builds and CI alike.
- **Container runtime:** Docker or Podman runs Hugo locally, through `run.sh` or `run.ps1`, with the official image `ghcr.io/gohugoio/hugo`. Use these scripts instead of installing Hugo. They pick Docker first when both are installed.
- **PaperMod** is the theme, pinned as a Git submodule in `themes/PaperMod`. Its current master needs a minimum Hugo version, so check that before upgrading either one. Upgrades are their own change.
- **GitHub** hosts the source, issues and CI in the public repo `coderdojo-wien/digital-austria.github.io`. It runs the workflows in `.github/workflows/`: `checks.yml` checks pull requests, `gh-pages.yml` runs the same checks on `main` and publishes it.
- **GitHub Pages** serves the site from the `gh-pages` branch of the same repo, with the custom domain from `static/CNAME`. CI replaces the branch after each merge to `main`, once the checks pass, so never edit it by hand.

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

- push to `gh-pages`
- edit generated output (`public/`, `resources/_gen/`)
- change the theme submodule

`public/` and `resources/_gen/` are generated; never commit them.

## Where to change things

- **Theme:** leave `themes/PaperMod` untouched, it is a Git submodule. Override its files under the same path in `layouts/` or `assets/`, such as `layouts/_partials/` and `assets/css/extended/`.
- **Events:** edit `data/events.json`. The home page renders it through `layouts/_partials/events.html`. It leaves out events that were over when the site was built.
- **Mentors:** edit `data/mentors.json`. The about page renders it through `layouts/_shortcodes/mentors.html`.
- **Home page:** buttons and dojo logos are `params.profileMode` in `config.yaml`; the layout is `layouts/_partials/index_profile.html`.
- **Menus:** `menu.main` in `config.yaml`.
- **Cookie banner:** `layouts/_partials/cookie-consent.html`. It is commented out in `extend_head.html` on purpose. Don't re-enable it without explicit instruction.

## Content rules

- This repo is public, and so is everything the build produces. Keep personal details of kids, parents and mentors out of the repo, its commits, pull requests and issues, unless they are approved for the website.
- Use only facts found in this repo or given by the maintainer. Ask when a date, place, partner, figure or name is missing.
- Change the legal pages (`content/page/imprint/`) only when asked.
- Downloads for a page, such as workshop handouts, go in its page folder next to `index.md`.

## Images

Default to the page folder, as a Hugo page bundle.

| Location | Use for | Embed as |
| --- | --- | --- |
| Page folder, next to `index.md` | Images used on one page only | `{{< figure src="name.webp" alt="Alt text" >}}` or `![Alt text](name.webp)` |
| `static/img/` | Images used on several pages, or by config, data or templates, such as logos, partners, mentors and events | `/img/name.webp` |

- **Alt text:** write it in German and say what the image shows. For a linked image, name the link's target.
- **Files:** WebP for photos, SVG for logos, descriptive lowercase names, at most about 1600 px wide. The hooks reject new files over 5 MB.
- **Cover images:** set `cover.image` in the front matter, with `relative: true` for an image in the page folder. `hidden: true` keeps it out of the page itself.
- **Check:** look at new images in the preview. The build doesn't report a wrong path; the link check does, except for images only used in social media previews.
- **Rights:** use only images the maintainer supplied or approved, because rights and consent of the people shown must be cleared.
- **Children:** a photo in which a child can be recognised needs the written consent of the parents or guardians for publication on this website. Add one only when the maintainer confirms that consent.
- **Existing images:** leave existing images where they are unless asked, because moving them changes their URLs.
- **`static/`:** only for files served unchanged at a fixed address, such as images shared across pages, favicons and `CNAME`.

## Search and AI visibility

Write for the reader first. Search engines and AI assistants both rely on clear, specific text that can be quoted on its own.

- **Title:** specific to the page and understandable without the menu around it.
- **Description:** give each page its own `description` in the front matter, around 150 characters. Without one, the page falls back to the generic site description.
- **Opening:** say in the first paragraph what the page offers, for whom and by whom.
- **Headings:** start at `##`, since the title is already the page's `#`. Use headings that name the topic or the reader's question.
- **Facts:** name dojos, places, dates and partners in the text, not only in images.
- **Links:** link related pages with `relref` and link text that names the target.
- **Moved pages:** keep URLs stable. If one must change, add the old path to `aliases` in the front matter.
- **Generated files:** the sitemap, `robots.txt` and the search index come from templates. Change the template or the config, never the output in `public/`.

## Definition of done

- The build succeeds: `./run.sh --build`.
- The link check on that build passes.
- Hooks pass.
- The work is committed on a feature branch, not on `main`.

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

## Coding standards

Read [CODING_STANDARDS.md](CODING_STANDARDS.md) before you write or change an ADR, commit an incompatible change, or tag a release.

## Checks

`pre-commit` runs gitleaks, markdownlint, actionlint and file checks (YAML, JSON, merge conflicts, files over 5 MB) on staged files, and commitlint on the commit message. Run `uv tool install pre-commit --with pre-commit-uv` once, then `pre-commit install --install-hooks` once per clone. Never bypass a hook with `--no-verify`; fix the cause.

`.github/workflows/checks.yml` runs on every pull request:

| Job | Checks |
| --- | --- |
| `pre-commit` | The same hooks on all files |
| `gitleaks` | The new commits for secrets |
| `commitlint` | The message of every commit in the pull request, Dependabot's included |
| `build` | The Hugo build and its internal links, with [lychee](https://lychee.cli.rs) |

On `main`, `gh-pages.yml` calls the same workflow, without `commitlint`, and then deploys the build it checked.

`main` is protected: changes need a pull request, and the CI jobs `pre-commit`, `gitleaks`, `commitlint` and `build` must pass. When you rename one of these jobs, the maintainer must update the required checks in the branch protection rule.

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
