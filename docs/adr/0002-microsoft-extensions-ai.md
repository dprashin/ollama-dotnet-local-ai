# 0002. Use Microsoft.Extensions.AI with OllamaSharp

- Status: Accepted
- Date: 2026-12-11

## Context

The API needs a .NET client for Ollama, and we want to avoid coupling business code to one provider's SDK and to make testing easy.

## Decision

Depend on the `Microsoft.Extensions.AI` abstractions (`IChatClient`) in application code and use OllamaSharp as the Ollama implementation, registered through DI.

## Consequences

- Positive: provider-swappable, middleware pipeline (logging, telemetry), trivial to fake in tests.
- Negative: abstraction may lag provider-specific features; two packages to track.

## Alternatives considered

- OllamaSharp directly: less abstraction, harder to test and swap.
- Semantic Kernel: heavier than needed for this scope.
- Hand-written `HttpClient`: more code, more maintenance.

## Related

REQ-003, REQ-004, REQ-020
