# Backlog draft (not yet created as issues)

Review and edit before creating issues. Each item gets: REQ id, acceptance criteria, labels, milestone.

## E1 - Environment (area:docker) - M2

- S1.1 Docker Compose with private CPU-only Ollama service (REQ-001, REQ-016)
- S1.2 Model pull/init step for `llama3.2:3b` with persistent volume (REQ-002)
- S1.3 Solution scaffold: .NET 9 API + test project (REQ-006)
- S1.4 `.env.example`, `.dockerignore`, local dev docs (REQ-006)

## E2 - API core (area:api) - M2/M3

- S2.1 Chat endpoint via `IChatClient` + OllamaSharp (REQ-003)
- S2.2 Health/readiness endpoints including Ollama check (REQ-005)
- S2.3 Validated options for model/endpoint (REQ-006)
- S2.4 Streaming chat responses (REQ-004)
- S2.5 Error handling with ProblemDetails and timeouts (REQ-003)

## E3 - Security (area:security) - M3

- S3.1 Authentication (JWT or API key) (REQ-010)
- S3.2 Authorization policies (REQ-011)
- S3.3 Rate limiting (REQ-012)
- S3.4 Input validation (REQ-013)
- S3.5 Safe prompt construction and injection tests (REQ-014)
- S3.6 Audit logging (REQ-015)
- S3.7 Complete threat model (STRIDE) (REQ-016) - M1

## E4 - Quality & CI (area:ci) - M4

- S4.1 Unit tests with fake `IChatClient` (REQ-020)
- S4.2 API tests with `WebApplicationFactory` (REQ-020)
- S4.3 Required CI checks and branch protection (REQ-021)
- S4.4 Coverage and analyzers (REQ-022)
- S4.5 Container image build and scan in CI (REQ-021)

## E5 - Docs & Release (area:docs) - M5

- S5.1 Article-style README with step-by-step guide (REQ-030)
- S5.2 Finalize architecture, ADRs, threat model (REQ-030)
- S5.3 Release process: release-please, v1.0.0 (REQ-031)
- S5.4 Troubleshooting and FAQ (REQ-030)
