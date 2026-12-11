# 0003. Clean/Onion layering in a single deployable with Minimal APIs

- Status: Accepted
- Date: 2026-12-11

## Context

The API must apply authn, authz, rate limiting, validation, prompt construction and audit logging in front of a private Ollama service. We need a structure that keeps this logic testable without a running model, keeps the provider replaceable, and stays small enough for a teaching project.

## Options considered

| Option | Verdict |
|--------|---------|
| **Clean/Onion layering, single deployable, Minimal APIs** | Chosen |
| MVC controllers | Rejected: no UI/views; Minimal APIs are lighter for a JSON API |
| Full DDD (aggregates, domain events) | Rejected: the domain is thin; the ceremony outweighs the value |
| Modular monolith | Rejected as premature; can be split out later if modules emerge |
| Vertical slice | Valid alternative; not chosen to keep layer boundaries explicit for teaching and dependency-rule enforcement |

## Decision

Single deployable ASP.NET Core Minimal API with four projects:

- `Domain`: entities/value objects (e.g. chat message, role), no dependencies.
- `Application`: use cases, validation, prompt construction, and ports (`IChatModel`, `IAuditLog`).
- `Infrastructure`: adapters; `IChatModel` implemented over `Microsoft.Extensions.AI` `IChatClient` + OllamaSharp ([ADR-0002](0002-microsoft-extensions-ai.md)); `IAuditLog` implementation.
- `Api`: Minimal API endpoints, composition root, authn/z, rate limiting middleware.

Dependency rule: `Api -> Application -> Domain`; `Infrastructure -> Application/Domain`; `Domain` depends on nothing. `Api` references `Infrastructure` only to register services in the composition root.

Cross-cutting placement:

- Authentication, authorization, rate limiting: ASP.NET Core middleware/policies in `Api`.
- Input validation: request-shape checks at the endpoint; business rules (length, roles, turns) in `Application`.
- Prompt construction: `Application` (pure, unit-testable; see `ollama-prompt-safety` skill).
- Audit logging: `IAuditLog` port in `Application`, implemented in `Infrastructure`.

Tests: one test project per layer; API tests via `WebApplicationFactory` with a fake `IChatModel`; one integration test against a real Ollama container using Testcontainers (category `Integration`, excluded from default CI).

## Consequences

- Positive: core logic testable without Ollama; provider swappable; clear rules.
- Negative: more projects and mapping for a small app; dependency rule needs enforcement (architecture tests or reference review).

## Related

Issue #3; REQ-003, REQ-006, REQ-010..REQ-015, REQ-020
