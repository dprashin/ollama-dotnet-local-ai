# Requirements (skeleton)

Status: draft for M1. Each requirement gets a stable id; issues and PRs reference it (see [traceability](traceability.md)).
Priority uses MoSCoW. Milestone is the target release.

## Functional

| ID | Requirement | Priority | Milestone |
|----|-------------|----------|-----------|
| REQ-001 | Ollama runs in Docker (CPU-only) as a private service started with one command | Must | M2 |
| REQ-002 | The default model `llama3.2:3b` is pulled and persisted in a volume | Must | M2 |
| REQ-003 | The API exposes a chat endpoint that returns a model completion | Must | M2 |
| REQ-004 | The API supports streaming responses | Should | M3 |
| REQ-005 | The API exposes health/readiness endpoints including Ollama reachability | Must | M2 |
| REQ-006 | Model and Ollama endpoint are configurable via validated options | Must | M2 |

## Security

| ID | Requirement | Priority | Milestone |
|----|-------------|----------|-----------|
| REQ-010 | Callers are authenticated (JWT bearer or API key) | Must | M3 |
| REQ-011 | Authorization policies restrict who may call which endpoint | Must | M3 |
| REQ-012 | Per-client rate limiting returns 429 | Must | M3 |
| REQ-013 | Input is validated (size, role, turns) and rejected with 400 | Must | M3 |
| REQ-014 | Prompts are constructed server-side with injection mitigations | Must | M3 |
| REQ-015 | Audit logging records caller, endpoint, outcome, correlation id without secrets | Must | M3 |
| REQ-016 | Ollama is not reachable from outside the Docker network | Must | M2 |

## Quality and delivery

| ID | Requirement | Priority | Milestone |
|----|-------------|----------|-----------|
| REQ-020 | Unit and API tests run in CI with a fake `IChatClient` | Must | M4 |
| REQ-021 | CI builds and tests on every PR; checks required before merge | Must | M4 |
| REQ-022 | Code coverage and static analysis are reported | Should | M4 |
| REQ-030 | Documentation allows a reader to reproduce the setup (README article) | Must | M5 |
| REQ-031 | Releases follow SemVer with a Keep a Changelog CHANGELOG | Must | M5 |
