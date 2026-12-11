# Architecture

```mermaid
flowchart LR
    C[Client] -->|HTTPS + token| A

    subgraph API[ASP.NET Core Minimal API]
        direction TB
        A1[Authentication] --> A2[Authorization]
        A2 --> A3[Rate limiting]
        A3 --> A4[Validation]
        A4 --> A5[Prompt construction]
        A5 --> A6[Audit logging]
    end

    A[API entry] --> A1
    A6 -->|IChatClient / OllamaSharp| O

    subgraph Private[Private Docker network]
        O[Ollama service] --> M[(Local model llama3.2:3b)]
    end
```

## Project layers ([ADR-0003](adr/0003-application-architecture.md))

```mermaid
flowchart TD
    Api[Api<br/>Minimal API, authn/z, rate limiting] --> App[Application<br/>use cases, validation, prompts, ports]
    App --> Dom[Domain]
    Infra[Infrastructure<br/>IChatClient + OllamaSharp, audit log] --> App
    Infra --> Dom
    Api -. composition root .-> Infra
```

Dependency rules: `Api -> Application -> Domain`; `Infrastructure -> Application/Domain`; `Domain` depends on nothing. Ports `IChatModel` and `IAuditLog` live in `Application` and are implemented in `Infrastructure`.

## Components

- **API** (.NET 9, Minimal API): the only public surface; uses `Microsoft.Extensions.AI` (`IChatClient`) with OllamaSharp.
- **Ollama**: CPU-only container, no published host port in production, models stored in a named volume.
- **Model**: `llama3.2:3b` by default, configurable.

## Principles

- Defense in depth at the API; Ollama has no auth of its own, so it stays private.
- Provider abstraction via `IChatClient` ([ADR-0002](adr/0002-microsoft-extensions-ai.md)).
- Local inference ([ADR-0001](adr/0001-use-ollama-local-inference.md)).
- Threats: [threat-model.md](threat-model.md).
