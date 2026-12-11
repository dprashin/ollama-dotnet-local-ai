# Requirements

Status: M1 draft for review. Each requirement has a stable id; issues and PRs reference it (see [traceability](traceability.md)).
Priority is MoSCoW. Milestone is the target (M2 Walking skeleton, M3 Hardening, M4 Quality, M5 Docs & Release).
Structure follows [ADR-0003](adr/0003-application-architecture.md) (Domain / Application / Infrastructure / Api).

## Functional

### REQ-001 Ollama runs in Docker, CPU-only, private
- Priority: Must - Milestone: M2
- Given Docker is installed, When the user runs the documented single command, Then the Ollama service starts without any GPU configuration.
- Given the stack is running, When a client on the host calls Ollama's port directly, Then the connection is refused (see REQ-016).

### REQ-002 Default model llama3.2:3b is provisioned and persisted
- Priority: Must - Milestone: M2
- Given a fresh environment, When the stack starts, Then `llama3.2:3b` is pulled automatically via an init step.
- Given the model was pulled, When the stack is restarted, Then the model is reused from a named volume without re-download.

### REQ-003 Chat/completion endpoint
- Priority: Must - Milestone: M2
- Given a valid request with one or more messages, When it is POSTed to the chat endpoint, Then the API returns 200 with the model's reply.
- Given Ollama is unreachable, When a chat request is sent, Then the API returns 503 ProblemDetails (REQ-007).

### REQ-004 Streaming responses
- Priority: Should - Milestone: M3
- Given a request asking for streaming, When the model generates tokens, Then the API streams them incrementally (SSE) and ends with a completion marker.
- Given the client disconnects mid-stream, When the cancellation is observed, Then generation is cancelled and resources are released.

### REQ-005 Health and readiness endpoints
- Priority: Must - Milestone: M2
- Given the API is running, When `/health/live` is called, Then it returns 200 without checking dependencies.
- Given Ollama or the model is unavailable, When `/health/ready` is called, Then it returns 503.

### REQ-006 Validated configuration
- Priority: Must - Milestone: M2
- Given model name, Ollama endpoint and limits are set via options/environment, When the app starts with an invalid value, Then startup fails fast with a clear message (`ValidateOnStart`).
- Given no override, Then the model defaults to `llama3.2:3b`.

### REQ-007 Consistent error handling
- Priority: Must - Milestone: M2
- Given any unhandled or domain error, When the API responds, Then it uses RFC 9457 ProblemDetails with a correlation id and no stack traces or internal details.

### REQ-008 Timeouts and cancellation
- Priority: Must - Milestone: M3
- Given a model call exceeds the configured timeout, When the timeout elapses, Then the request is cancelled and the API returns 504.
- Given the caller aborts the request, Then the `CancellationToken` propagates to the model call.

## Security

### REQ-010 Authentication
- Priority: Must - Milestone: M3
- Given no or invalid credentials, When a protected endpoint is called, Then the API returns 401.
- Given valid credentials, Then the caller identity is available to audit logging and rate limiting.

### REQ-011 Authorization
- Priority: Must - Milestone: M3
- Given an authenticated caller lacking the required policy/scope, When it calls the chat endpoint, Then the API returns 403.

### REQ-012 Rate limiting
- Priority: Must - Milestone: M3
- Given a caller exceeds the configured requests per window, When another request arrives, Then the API returns 429 with `Retry-After`.
- Given limits are per caller, Then one caller's usage does not affect another's.

### REQ-013 Input validation
- Priority: Must - Milestone: M3
- Given a request with an empty body, disallowed role, too many turns, or content over the maximum length, When it is sent, Then the API returns 400 and does not call the model.

### REQ-014 Safe prompt construction
- Priority: Must - Milestone: M3
- Given user content containing instructions such as "ignore previous instructions", When the prompt is built, Then the fixed system prompt is unchanged and user text is only in the user role.
- Given model output, Then it is treated as untrusted data and never used for authorization decisions.

### REQ-015 Audit logging
- Priority: Must - Milestone: M3
- Given any request to a protected endpoint, When it completes, Then an audit event records caller, endpoint, outcome, size metadata and correlation id.
- Given the audit event, Then it contains no prompt text, tokens or secrets.

### REQ-016 Ollama is not externally reachable
- Priority: Must - Milestone: M2
- Given the compose configuration, Then Ollama publishes no host port and is on an internal network reachable only by the API.

### REQ-017 Secret management
- Priority: Must - Milestone: M3
- Given credentials/keys are needed, Then they come from environment or secret stores, only `.env.example` with placeholders is committed, and CI secret scanning is enabled.

### REQ-018 Supply-chain hygiene
- Priority: Should - Milestone: M4
- Given container images and models, Then image tags are pinned, only the documented model source is used, and images are scanned in CI.

## Quality and delivery

### REQ-020 Automated tests with a fake model
- Priority: Must - Milestone: M4
- Given the default CI run, When tests execute, Then unit and API tests pass using a fake `IChatModel`/`IChatClient` and no running Ollama.

### REQ-021 CI on every PR
- Priority: Must - Milestone: M2 (build) / M4 (required checks)
- Given a PR, When CI runs, Then build and tests execute and merging requires green required checks.

### REQ-022 Coverage and static analysis
- Priority: Should - Milestone: M4
- Given CI, Then code coverage and analyzer results are reported and a minimum coverage threshold is enforced.

### REQ-023 Layer dependency rules are enforced
- Priority: Should - Milestone: M4
- Given the dependency rule of ADR-0003, When an illegal project reference or namespace use is introduced, Then an architecture test fails.

### REQ-024 Real-model integration test
- Priority: Could - Milestone: M4
- Given the `Integration` category, When run explicitly, Then a Testcontainers-based Ollama test exercises the full path; it is excluded from default CI.

## Non-functional

### REQ-040 Observability
- Priority: Should - Milestone: M3
- Given any request, Then structured logs carry a correlation id, and request duration and model latency are emitted (OpenTelemetry-compatible).

### REQ-041 Performance expectations
- Priority: Should - Milestone: M4
- Given CPU-only inference with the default model on a documented reference machine, Then time-to-first-token and throughput are measured and documented; API overhead excluding model time stays under 50 ms at p95.

### REQ-042 Offline operation and data privacy
- Priority: Must - Milestone: M2
- Given the model has been pulled, When the host has no internet access, Then chat requests still work and no prompt or response data leaves the machine.

## Documentation

### REQ-030 Reproducible documentation
- Priority: Must - Milestone: M5
- Given only the README, When a reader follows it on a clean machine, Then they reach a working chat call.

### REQ-031 Versioning and changelog
- Priority: Must - Milestone: M5
- Given merged Conventional Commits, Then releases follow SemVer and the CHANGELOG follows Keep a Changelog via release-please.

## Traceability matrix

Issue and PR columns are filled in once issues exist.

| REQ | Epic | Milestone | Issue | PR |
|-----|------|-----------|-------|----|
| REQ-001 | E1 Environment | M2 | | |
| REQ-002 | E1 Environment | M2 | | |
| REQ-003 | E2 API core | M2 | | |
| REQ-004 | E2 API core | M3 | | |
| REQ-005 | E2 API core | M2 | | |
| REQ-006 | E1 Environment / E2 API core | M2 | | |
| REQ-007 | E2 API core | M2 | | |
| REQ-008 | E2 API core | M3 | | |
| REQ-010 | E3 Security | M3 | | |
| REQ-011 | E3 Security | M3 | | |
| REQ-012 | E3 Security | M3 | | |
| REQ-013 | E3 Security | M3 | | |
| REQ-014 | E3 Security | M3 | | |
| REQ-015 | E3 Security | M3 | | |
| REQ-016 | E1 Environment | M2 | | |
| REQ-017 | E3 Security | M3 | | |
| REQ-018 | E4 Quality & CI | M4 | | |
| REQ-020 | E4 Quality & CI | M4 | | |
| REQ-021 | E4 Quality & CI | M2 / M4 | | |
| REQ-022 | E4 Quality & CI | M4 | | |
| REQ-023 | E4 Quality & CI | M4 | | |
| REQ-024 | E4 Quality & CI | M4 | | |
| REQ-030 | E5 Docs & Release | M5 | | |
| REQ-031 | E5 Docs & Release | M5 | | |
| REQ-040 | E2 API core | M3 | | |
| REQ-041 | E4 Quality & CI | M4 | | |
| REQ-042 | E1 Environment | M2 | | |
