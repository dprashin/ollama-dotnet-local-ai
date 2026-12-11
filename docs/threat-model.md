# Threat model

Status: M1 draft for review. Method: STRIDE per trust boundary plus LLM-specific risks. Mitigations map to [requirements](requirements.md).
Architecture: Client -> API (Api/Application layers) -> private Ollama -> local model ([architecture](architecture.md)).

## Assets

| Asset | Why it matters |
|-------|----------------|
| Prompts and responses | May contain sensitive user data |
| API credentials / tokens | Grant access to compute and data |
| Host CPU/RAM capacity | Finite; exhaustion denies service |
| Model files and images | Integrity affects all outputs |
| Audit log | Accountability; must be accurate and free of sensitive data |
| System prompt and configuration | Defines safe behavior |

## Trust boundaries

1. **TB1** Client / Internet -> API (untrusted input)
2. **TB2** API -> Ollama over the private Docker network (Ollama has no authentication)
3. **TB3** Ollama -> model files in the named volume / model registry download
4. **TB4** API -> log/audit sink

## STRIDE

| ID | Boundary | Threat | STRIDE | Mitigation | REQ |
|----|----------|--------|--------|-----------|-----|
| T-01 | TB1 | Unauthenticated or forged-token access | S | JWT/API key authentication, strict validation | REQ-010 |
| T-02 | TB1 | Caller reaches endpoints beyond their rights | E | Authorization policies | REQ-011 |
| T-03 | TB1 | Request body or headers tampered to bypass checks | T | Server-side validation, HTTPS, typed binding | REQ-013 |
| T-04 | TB1 | Caller denies making a request | R | Audit log with caller id and correlation id | REQ-015 |
| T-05 | TB1/TB4 | Prompts, tokens or PII leak via logs or error messages | I | Metadata-only audit, ProblemDetails without internals, secret management | REQ-007, REQ-015, REQ-017 |
| T-06 | TB1 | Flooding or very large prompts exhaust CPU | D | Rate limiting, size and turn limits, timeouts | REQ-012, REQ-013, REQ-008 |
| T-07 | TB2 | Direct access to Ollama bypasses all API controls | S/E | No published port, internal network | REQ-001, REQ-016 |
| T-08 | TB2 | Eavesdropping or tampering between API and Ollama | I/T | Isolated network; residual risk accepted for single host | REQ-016 |
| T-09 | TB3 | Malicious or tampered image/model | T | Pinned tags, documented model source, image scanning | REQ-002, REQ-018 |
| T-10 | TB4 | Audit log tampering or loss | T/R | Append-only sink, structured logs shipped off-container | REQ-015, REQ-040 |

## LLM-specific risks

| ID | Risk | Description | Mitigation | REQ |
|----|------|-------------|-----------|-----|
| L-01 | Prompt injection | User text tries to override system instructions | Fixed system prompt, role separation, delimiting, injection test suite | REQ-014, REQ-020 |
| L-02 | Insecure output handling | Output rendered/executed by a consumer or used for decisions | Treat output as untrusted; never use for authz; document encoding duty | REQ-014 |
| L-03 | Sensitive data leakage | Model echoes system prompt or earlier context; secrets placed in prompts | No secrets in prompts, minimal system prompt content, per-request context only | REQ-014, REQ-017 |
| L-04 | Resource exhaustion | Long generations or many concurrent requests on CPU | Max tokens, timeouts, rate limits, concurrency cap | REQ-008, REQ-012, REQ-041 |
| L-05 | Model supply chain / untrusted models | Pulling arbitrary models or unverified images | Allow-list of model names, pinned images, no user-selected model | REQ-002, REQ-006, REQ-018 |
| L-06 | PII in logs | Prompt text stored in logs or traces | Log sizes/metadata only; redaction; no prompt text by default | REQ-015, REQ-040 |
| L-07 | Hallucination / unreliable output | Incorrect content presented as fact | Document limitations in README; not security-critical | REQ-030 |

## Residual risks

- Prompt injection cannot be fully eliminated; mitigations reduce impact only. The model must never be given authority (no tool execution, no authz decisions).
- Single-host deployment: traffic between API and Ollama is unencrypted on the internal Docker network.
- A 3B CPU model is slow; sustained abuse by an authenticated caller can still degrade service within rate limits.
- Host compromise (Docker socket, volumes) is out of scope.

## Open questions

- Authentication scheme: JWT vs API key (decide in M3 via ADR).
- Audit log retention and sink.
- Whether to allow per-request model selection (default: no, see L-05).
