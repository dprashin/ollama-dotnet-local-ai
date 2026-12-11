# Threat model (skeleton)

Status: to be completed in M1 (STRIDE per component).

## Assets

- Model availability and compute (CPU) capacity
- Confidentiality of prompts and responses
- API credentials / tokens
- Audit log integrity

## Trust boundaries

1. Internet/Client -> API
2. API -> Ollama (private Docker network)
3. Host -> Docker volumes (models)

## Threats (initial list)

| ID | Threat | STRIDE | Mitigation | REQ |
|----|--------|--------|-----------|-----|
| T-01 | Unauthenticated access to the API | S | JWT/API key authn | REQ-010 |
| T-02 | Privilege escalation across endpoints | E | Authorization policies | REQ-011 |
| T-03 | Resource exhaustion / denial of service | D | Rate limiting, size limits, timeouts | REQ-012, REQ-013 |
| T-04 | Prompt injection / jailbreak | T | Server-side prompt building, role separation | REQ-014 |
| T-05 | Sensitive data in logs | I | Metadata-only audit logging | REQ-015 |
| T-06 | Direct access to Ollama | S/E | No published port, internal network | REQ-016 |
| T-07 | Malicious model/image supply chain | T | Pinned image tags, known model source | REQ-002 |
| T-08 | Unsafe model output used downstream | T | Treat output as untrusted | REQ-014 |

## Open questions

- Which authn scheme (JWT vs API key)?
- Retention of audit logs?
