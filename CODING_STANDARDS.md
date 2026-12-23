# Coding standards

## Architectural decision records

ADRs live in `docs/adr/` and follow [MADR](https://adr.github.io/madr/), see [ADR-0000](docs/adr/0000-use-markdown-architectural-decision-records.md).

- Start from [`adr-template-minimal.md`](docs/adr/adr-template-minimal.md).
- Use the full [`adr-template.md`](docs/adr/adr-template.md) only when the decision needs its additional sections, such as decision drivers, confirmation, or pros and cons of each option.
- `adr-template-bare-minimal.md` and `adr-template-bare.md` are the same two templates without explanations.
- Save as `docs/adr/NNNN-short-title.md` with the next free number.
- Every ADR must pass markdownlint with MADR's configuration, `docs/adr/.markdownlint.yml`. pre-commit and the CI check it. Only the two bare templates are excluded, as in [MADR's own lint workflow](https://github.com/adr/madr/blob/develop/.github/workflows/lint.yaml): their empty sections can't pass.
