---
description: Review a pull request against project rules
---
Review PR: ${input:pr:PR number or URL}

Check, and report findings by severity (blocker / should-fix / nit):

- Traceability: title is a Conventional Commit; body has `Closes #n` and `REQ-xxx`; branch is `feat/<issue>-slug`.
- Correctness and tests: new behavior covered; fake `IChatClient` used; acceptance criteria met.
- Security: authn/z, input validation, rate limiting, prompt-injection handling, audit logging without sensitive data, Ollama not exposed.
- Secrets: none committed (code, config, compose, tests, logs).
- Docker: CPU-only, pinned images, non-root, no public Ollama port.
- Docs: README/docs/ADR/CHANGELOG-relevant commit messages.

Only report issues you are confident about; skip pure style.
