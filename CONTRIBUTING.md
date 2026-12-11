# Contributing

## Workflow

1. **Issue first.** Every change starts from a GitHub issue (use the templates). Include a REQ id from [docs/requirements.md](docs/requirements.md).
2. **Branch** from `main` as `feat/<issue>-slug` (also `fix/`, `docs/`, `chore/`, `ci/`, `test/`), e.g. `feat/42-chat-endpoint`.
3. **Commit** using [Conventional Commits](https://www.conventionalcommits.org/): `type(scope): subject`. Intermediate commits carry the footer `Refs: #<issue>`.
4. **Open a PR** whose Conventional Commit title ends with `(#<issue>)`, e.g. `feat(api): add chat endpoint (#42)`. The body has `REQ-xxx`, and `Closes #<issue>` only on the PR that finishes the issue (use `Refs #<issue>` otherwise). The `pr-checks` workflow enforces this.
5. **Squash merge** after CI is green; the PR title becomes the commit on `main` and feeds the CHANGELOG via release-please.

`main` is protected: no direct pushes.

## Rules

- No secrets, tokens or personal data in commits, issues, logs or tests.
- Add/adjust tests and docs with code; record decisions as ADRs in `docs/adr/`.
- Follow `.github/copilot-instructions.md` (also useful for human contributors).

## Releases

SemVer, driven by release-please from Conventional Commits. Do not edit `CHANGELOG.md` by hand.
