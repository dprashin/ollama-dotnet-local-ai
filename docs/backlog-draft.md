# Backlog draft (DRAFT - not yet created as issues)

Review and edit before creating issues. Estimates: S (<= 0.5 day), M (1-2 days), L (3+ days). Each story gets labels (`type:story`, `area:*`, `priority:*`) and a milestone. Layers refer to [ADR-0003](adr/0003-application-architecture.md).

## E1 - Environment (area:docker) - M2

- **S1.1 Docker Compose with private CPU-only Ollama** - REQ-001, REQ-016 - M
  - AC: Given `docker compose up`, Then Ollama runs without GPU settings. Given the host, When calling Ollama's port, Then connection refused. Only the API service shares its network.
- **S1.2 Model init step and persistent volume** - REQ-002, REQ-042 - S
  - AC: Given a fresh start, Then `llama3.2:3b` is pulled once; Given a restart, Then it is reused offline.
- **S1.3 Solution scaffold (Domain, Application, Infrastructure, Api + test projects)** - REQ-006, REQ-021 - M
  - AC: Given the repo, Then `dotnet build` and `dotnet test` succeed on .NET 9 and references follow the dependency rule.
- **S1.4 `.env.example`, `.dockerignore`, local dev docs** - REQ-006, REQ-017 - S
  - AC: Given a clone, When following the doc, Then the stack runs with placeholders only; no secrets committed.

## E2 - API core (area:api) - M2/M3

- **S2.1 Chat endpoint via `IChatModel` adapter over `IChatClient` + OllamaSharp** - REQ-003 - M - M2
  - AC: Given a valid request, Then 200 with reply; Given Ollama down, Then 503 ProblemDetails.
- **S2.2 Health/readiness endpoints** - REQ-005 - S - M2
  - AC: Live returns 200 always; ready returns 503 when Ollama/model is unavailable.
- **S2.3 Validated options** - REQ-006 - S - M2
  - AC: Invalid config fails startup; default model is `llama3.2:3b`.
- **S2.4 Global error handling (ProblemDetails + correlation id)** - REQ-007 - S - M2
  - AC: Any error yields ProblemDetails without internals.
- **S2.5 Streaming chat responses (SSE)** - REQ-004 - L - M3
  - AC: Tokens arrive incrementally; client disconnect cancels generation.
- **S2.6 Timeouts and cancellation** - REQ-008 - S - M3
  - AC: Exceeded timeout returns 504; token propagates to the model call.
- **S2.7 Observability (structured logs, metrics, correlation id)** - REQ-040 - M - M3
  - AC: Each request logs correlation id; duration and model latency are emitted.

## E3 - Security (area:security) - M3 (S3.7 in M1)

- **S3.1 Authentication (decide JWT vs API key via ADR, then implement)** - REQ-010 - M
  - AC: No/invalid credentials return 401; identity flows to audit/rate limiting.
- **S3.2 Authorization policies** - REQ-011 - S
  - AC: Caller without policy gets 403.
- **S3.3 Per-caller rate limiting** - REQ-012 - S
  - AC: Over-limit returns 429 with `Retry-After`; callers isolated.
- **S3.4 Input validation** - REQ-013 - S
  - AC: Invalid size/role/turns return 400 without calling the model.
- **S3.5 Safe prompt construction and injection tests** - REQ-014, REQ-020 - M
  - AC: Injection samples cannot alter the system prompt; user text only in user role.
- **S3.6 Audit logging (`IAuditLog`)** - REQ-015 - M
  - AC: Each protected request emits an audit event with no prompt text or secrets.
- **S3.7 Secret handling and secret scanning** - REQ-017 - S
  - AC: Secrets come from env/secret store; scanning enabled in CI.
- **S3.8 Threat-model review and sign-off** - REQ-014..REQ-018 - S - M1
  - AC: Every threat in `threat-model.md` maps to a REQ and a story.

## E4 - Quality & CI (area:ci) - M4 (S4.6 in M2)

- **S4.1 Unit tests with fake `IChatModel`** - REQ-020 - M
  - AC: Domain/Application tests run without Ollama.
- **S4.2 API tests with `WebApplicationFactory` (401/403/400/429)** - REQ-020 - M
  - AC: Each security status code has a test.
- **S4.3 Required checks and branch protection** - REQ-021 - S
  - AC: PRs cannot merge without green ci and pr-checks.
- **S4.4 Coverage and analyzers** - REQ-022 - S
  - AC: Coverage reported; threshold enforced.
- **S4.5 Image build and scan in CI** - REQ-018 - M
  - AC: Pinned images; scan runs on PRs.
- **S4.6 CI build/test of the solution** - REQ-021 - S - M2
  - AC: ci workflow builds and tests the solution created in S1.3.
- **S4.7 Architecture tests for layer rules** - REQ-023 - S
  - AC: Illegal reference fails the build.
- **S4.8 Testcontainers Ollama integration test** - REQ-024 - M
  - AC: `Integration` category test passes locally; excluded from default CI.
- **S4.9 Performance baseline** - REQ-041 - S
  - AC: TTFT/throughput documented for a reference machine.

## E5 - Docs & Release (area:docs) - M5

- **S5.1 Article-style README with step-by-step guide** - REQ-030 - L
  - AC: A reader reaches a working chat call from a clean machine.
- **S5.2 Finalize architecture, ADRs, threat model** - REQ-030 - M
  - AC: Docs match the implementation.
- **S5.3 Release process and v1.0.0** - REQ-031 - S
  - AC: release-please produces v1.0.0 with Keep a Changelog notes.
- **S5.4 Troubleshooting and FAQ (incl. limits of a 3B CPU model)** - REQ-030, REQ-041 - S
  - AC: Common failures documented with fixes.
