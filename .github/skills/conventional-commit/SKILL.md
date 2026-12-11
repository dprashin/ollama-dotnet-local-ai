---
name: conventional-commit
description: Write Conventional Commits messages and PR titles for this repo. Use when committing or titling a PR.
---
# Conventional commit

Format: `type(scope)!: subject` - imperative, lowercase, no trailing period, max 72 chars.

- Types: feat (minor bump), fix (patch), docs, style, refactor, perf, test, build, ci, chore, revert.
- Scopes: api, docker, security, docs, ci.
- Breaking change: `!` after the scope and a `BREAKING CHANGE:` footer (major bump; pre-1.0 bumps minor).
- Body explains why. Footer: `Refs: REQ-xxx`, `Closes #n`.
- Example: `feat(api): add rate limiting to chat endpoint`
- These messages drive release-please and the CHANGELOG, so be precise.
