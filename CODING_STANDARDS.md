# Coding standards

Rules for changes to this repository, in addition to [AGENTS.md](AGENTS.md).

## Foundations

| Standard | Governs | Checked by | Enforced in |
| --- | --- | --- | --- |
| [CommonMark](https://spec.commonmark.org/), [GitHub Flavored Markdown](https://github.github.com/gfm/) via [markdownlint](https://github.com/DavidAnson/markdownlint/blob/main/doc/Rules.md) | Pages in `content/`, README, AGENTS.md and all documents under `docs/`. Hugo pages may use inline HTML, bare URLs and a `#` heading in the body (`.markdownlint-cli2.yaml`) | markdownlint-cli2 | pre-commit, CI |
| [MADR 4](https://adr.github.io/madr/) | ADRs in `docs/adr/`, see [Architectural decision records](#architectural-decision-records) | Reviewer | review |
| [MADR markdownlint configuration](https://github.com/adr/madr/blob/develop/.github/workflows/lint.yaml) | ADRs are linted with MADR's configuration (`docs/adr/.markdownlint.yml`: line length and duplicate headings allowed); the bare templates are excluded, as in MADR's own workflow | markdownlint-cli2 | pre-commit, CI |
| [Conventional Commits](https://www.conventionalcommits.org/) | Commit messages, see AGENTS.md | commitlint | pre-commit, CI |
| [Semantic Versioning 2.0.0](https://semver.org/) | Versions and tags, see [Versioning](#versioning) | Reviewer | review |
| [Secrets Management](https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_Cheat_Sheet.html), [CWE-798](https://cwe.mitre.org/data/definitions/798.html) | No credentials in the repo or its history | gitleaks | pre-commit, CI |
| [GitHub Actions workflow syntax](https://docs.github.com/actions/reference/workflows-and-actions/workflow-syntax) | Workflows in `.github/workflows/` | actionlint | pre-commit, CI |
| [Hugo theme overrides](https://gohugo.io/templates/lookup-order/) | PaperMod stays untouched as a Git submodule; changes go in `layouts/` and `assets/` under the same path | Reviewer | review |

Where a repo decision (ADR) departs from a standard, the ADR wins.

## Architectural decision records

ADRs live in `docs/adr/` and follow [MADR](https://adr.github.io/madr/), see [ADR-0000](docs/adr/0000-use-markdown-architectural-decision-records.md).

- Start from [`adr-template-minimal.md`](docs/adr/adr-template-minimal.md).
- Use the full [`adr-template.md`](docs/adr/adr-template.md) only when the decision needs its additional sections, such as decision drivers, confirmation, or pros and cons of each option.
- `adr-template-bare-minimal.md` and `adr-template-bare.md` are the same two templates without explanations.
- Save as `docs/adr/NNNN-short-title.md` with the next free number.
- Every ADR must pass markdownlint with MADR's configuration, `docs/adr/.markdownlint.yml`. pre-commit and the CI check it. Only the two bare templates are excluded, as in [MADR's own lint workflow](https://github.com/adr/madr/blob/develop/.github/workflows/lint.yaml): their empty sections can't pass.

## Versioning

The repository as a whole has one version, following [Semantic Versioning 2.0.0](https://semver.org/). Tag releases as `vMAJOR.MINOR.PATCH`.

| Part | Raise it for | Commit type |
| --- | --- | --- |
| MAJOR | Incompatible changes, such as a page address that moves without an alias, a changed format of `data/events.json` or `data/mentors.json`, or changed shortcode parameters | `!` or `BREAKING CHANGE:` |
| MINOR | New, compatible functionality | `feat` |
| PATCH | Compatible bug fixes | `fix` |

The footer `BREAKING CHANGE:` says what the maintainer has to do.

## Repo rules

A rule is added when a review finds something no tool can check, with a link to what prompted it.
