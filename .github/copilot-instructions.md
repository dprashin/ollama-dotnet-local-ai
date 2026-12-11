# Copilot instructions

Project: **Ollama with .NET** - run AI models locally using C# and Docker.
Architecture: Client -> ASP.NET Core Minimal API (authn, authz, rate limiting, validation, prompt construction, audit logging) -> Ollama (private Docker service) -> local model (default `llama3.2:3b`, CPU-only).

## Workflow rules

- **Issue first.** Never start work without a GitHub issue. Branch as `feat/<issue>-slug` (or `fix/`, `docs/`, `chore/`...). Never push to `main`.
- **Conventional Commits** for commits and PR titles: `type(scope): subject` (types: feat, fix, docs, style, refactor, perf, test, build, ci, chore, revert). Scopes: api, docker, security, docs, ci.
- Branch name: `<type>/<issue>-slug`. Intermediate commits use footer `Refs: #n`.
- PR/squash title ends with `(#n)`, e.g. `feat(api): add chat endpoint (#42)`. PR body has `REQ-xxx`, and `Closes #n` only on the PR that finishes the issue. Squash merge.
- **Architecture (ADR-0003):** Clean/Onion, single deployable, 4 projects (Domain, Application, Infrastructure, Api); `Api -> Application -> Domain`, `Infrastructure -> Application/Domain`; ports `IChatModel`, `IAuditLog`.
- **No secrets** in code, config, logs, tests or docs. Use environment variables / user-secrets; commit only `.env.example` with placeholders.
- **Traceability chain:** REQ -> Issue -> PR -> Commit -> CHANGELOG -> Release. See `docs/traceability.md`.
- Record significant decisions as ADRs in `docs/adr/` (use the `adr-writer` skill).

## .NET 9 conventions

- Target `net9.0`; nullable enabled; warnings as errors; implicit usings on.
- ASP.NET Core **Minimal API**, endpoint groups, `TypedResults`, DI everywhere; no static state.
- AI access only through `Microsoft.Extensions.AI` (`IChatClient`) with OllamaSharp as provider.
- Options pattern with validation (`ValidateOnStart`); `async` all the way with `CancellationToken`.
- Validate all input at the boundary; never trust user text in prompts (see `ollama-prompt-safety` skill).
- Ollama must never be exposed publicly; only the API talks to it.
- Structured logging (`ILogger`); audit log events must not contain prompt secrets or tokens.

## Tests

xUnit, `WebApplicationFactory` for API tests, fake `IChatClient` instead of a real model in unit tests. See `.github/instructions/`.

## Prompts and skills

Prompts: `.github/prompts/` (plan-epic, review-pr). Skills: `.github/skills/` (create-issue, adr-writer, conventional-commit, changelog-entry, ollama-prompt-safety).
