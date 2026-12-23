# digital-austria.github.io

Website of digital.austria, Verein zur Förderung der Informationstechnologie, live at <https://digital-austria.at>. Built with [Hugo](https://gohugo.io) and the [PaperMod](https://github.com/adityatelange/hugo-PaperMod) theme, hosted on GitHub Pages.

## Getting started

You need Git, [uv](https://docs.astral.sh/uv/), and Docker. Hugo itself runs in a container.

```bash
git clone --recurse-submodules https://github.com/coderdojo-wien/digital-austria.github.io.git
cd digital-austria.github.io
uv tool install pre-commit
pre-commit install --install-hooks
docker compose up
```

The preview runs at <http://localhost:1313/> until you press Ctrl+C.

## Making changes

Page texts are in `content/`, one folder per page with its images and downloads. Events are in `data/events.json`.

1. Create a branch from `main`.
2. Make the change and check it in the preview.
3. Commit with a [Conventional Commits](https://www.conventionalcommits.org/) message, such as `feat: add workshop page`. The hooks check your files and the message.
4. Open a pull request. Once the checks pass and it is merged, the site is published automatically.

### More details

[AGENTS.md](AGENTS.md) describes the tech stack, the checks and the Git workflow in detail, for people as well as coding agents.
