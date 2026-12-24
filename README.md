# digital-austria.github.io

Website of digital.austria, Verein zur Förderung der Informationstechnologie, live at <https://digital-austria.at>. Built with [Hugo](https://gohugo.io) and the [PaperMod](https://github.com/adityatelange/hugo-PaperMod) theme, hosted on GitHub Pages.

## Getting started

You need Git, [uv](https://docs.astral.sh/uv/), and Docker or Podman. Hugo itself runs in a container.

```bash
git clone --recurse-submodules https://github.com/coderdojo-wien/digital-austria.github.io.git
cd digital-austria.github.io
git config submodule.recurse true
uv tool install pre-commit --with pre-commit-uv
pre-commit install --install-hooks
./run.sh
```

With `submodule.recurse`, the theme follows when you switch branches or pull. Without it, Git leaves the theme at its old version. Run the command once in existing clones too.

In PowerShell, use `./run.ps1` instead of `./run.sh`. If Windows blocks the script, run `powershell -ExecutionPolicy Bypass -File run.ps1`.

The preview runs at <http://localhost:1313/> until you press Ctrl+C.

## Making changes

Page texts are in `content/`, one folder per page with its images and downloads. Events are in `data/events.json`.

1. Create a branch from `main`.
2. Make the change and check it in the preview. `./run.sh --build` (PowerShell: `./run.ps1 -Build`) runs the same build as CI.
3. Commit with a [Conventional Commits](https://www.conventionalcommits.org/) message, such as `feat: add workshop page`. The hooks check your files and the message.
4. Open a pull request. Once the checks pass and it is merged, the site is published automatically.

## Checks

[pre-commit](https://pre-commit.com/) checks every commit:

| Hook | Checks |
| --- | --- |
| gitleaks | staged changes for secrets |
| markdownlint-cli2 | Markdown files against `.markdownlint-cli2.yaml`, ADRs against `docs/adr/.markdownlint.yml` |
| actionlint | the workflows in `.github/workflows/` |
| check-yaml, check-json | the syntax of YAML and JSON files |
| check-merge-conflict | leftover merge conflict markers |
| check-added-large-files | new files over 5 MB |
| commitlint | the commit message against `.commitlintrc.yaml` |

Set up once per clone, as in [Getting started](#getting-started):

1. Install pre-commit with uv: `uv tool install pre-commit --with pre-commit-uv`. Update it with `uv tool upgrade pre-commit`.
2. Run `pre-commit install --install-hooks`.

Run all hooks on all files with `pre-commit run --all-files`. If a hook changed files, stage them and commit again. Never bypass a hook with `--no-verify`; fix the cause.

The workflow `.github/workflows/checks.yml` runs the same checks on every pull request, with gitleaks over the new commits and commitlint over their messages. It also builds the site and checks its internal links.

Dependabot opens weekly pull requests for GitHub Actions and hooks (`.github/dependabot.yml`).

## More details

[AGENTS.md](AGENTS.md) describes the tech stack, the checks and the Git workflow in detail, for people as well as coding agents. [docs/agents/content.md](docs/agents/content.md) has the rules for page texts and images.
