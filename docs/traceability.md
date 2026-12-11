# Traceability and milestones

## Chain

```
REQ (docs/requirements.md) -> Issue (acceptance criteria) -> PR ("Closes #n", REQ-xxx)
  -> Conventional Commit (squash) -> CHANGELOG (release-please) -> Release (SemVer tag)
```

Rules: every issue cites a REQ id; every PR closes an issue and cites a REQ id (enforced by `pr-checks`); tests reference the REQ they verify.

## Milestones

| Milestone | Name | Goal | Release |
|-----------|------|------|---------|
| M0 | Foundation | Repo governance, templates, labels, workflows, docs skeleton | 0.0.0 |
| M1 | Requirements & Design | Finalize requirements, architecture, threat model, ADRs, backlog | - |
| M2 | Walking skeleton | Docker (Ollama) + minimal API + chat endpoint + CI build | v0.1.0 |
| M3 | Hardening | Authn/z, rate limiting, validation, prompt safety, audit logging | v0.2.0 |
| M4 | Quality | Test suite, coverage, static analysis, required CI checks | v0.3.0 |
| M5 | Docs & Release | Article-style README, polished docs, release candidate | v1.0.0 |

Backlog draft: [backlog-draft.md](backlog-draft.md).
