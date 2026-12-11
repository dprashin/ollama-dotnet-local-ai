---
applyTo: "**/*.cs,**/*.csproj,**/*.props"
---
# C# / .NET 9 instructions

- `net9.0`, `<Nullable>enable</Nullable>`, `<TreatWarningsAsErrors>true</TreatWarningsAsErrors>`.
- File-scoped namespaces, primary constructors where clear, `record` for DTOs, `sealed` by default.
- Minimal API: group endpoints with `MapGroup`, return `TypedResults`, one file per endpoint group.
- Layers (ADR-0003): Domain <- Application <- Api; Infrastructure -> Application/Domain. Domain has no dependencies; ports (`IChatModel`, `IAuditLog`) live in Application; Api only references Infrastructure in the composition root.
- Use `IChatClient` (Microsoft.Extensions.AI) - never call OllamaSharp types from endpoints directly.
- Bind configuration via validated options classes; no magic strings for model names or URLs.
- Always pass `CancellationToken`; no `.Result`/`.Wait()`.
- Validate request DTOs (length limits, allowed roles) before building prompts.
- Never log full prompts, tokens or API keys; audit log records who, what endpoint, outcome, correlation id.
- Public APIs get XML docs only when non-obvious; keep comments sparse.
