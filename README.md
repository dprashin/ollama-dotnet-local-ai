# Ollama with .NET: run AI models locally using C# and Docker

> Status: **M0 - repo foundation** (no application code yet). See [docs/traceability.md](docs/traceability.md) for the roadmap.

A hands-on guide and reference implementation for running a local LLM (default `llama3.2:3b`, CPU-only) with Ollama in Docker and calling it securely from an ASP.NET Core Minimal API on .NET 9.

## Why run models locally?

<!-- Privacy, cost, offline, control. Short motivation. -->

## Architecture

Client -> API (authn, authz, rate limiting, validation, prompt construction, audit logging) -> Ollama (private service) -> local model.
Details: [docs/architecture.md](docs/architecture.md), [docs/threat-model.md](docs/threat-model.md).

## Prerequisites

- .NET 9 SDK
- Docker (Desktop or Engine) with ~8 GB free RAM

## Quick start

<!-- Filled in M2: docker compose up, pull model, call the API. -->

## Step by step

1. Start Ollama in Docker
2. Pull `llama3.2:3b`
3. Create the Minimal API with `Microsoft.Extensions.AI` + OllamaSharp
4. Add authentication and authorization
5. Add rate limiting and validation
6. Build prompts safely
7. Add audit logging
8. Test and run in CI

## Security considerations

<!-- Summarize threat model and prompt-injection handling. -->

## Project process

Issue-first, Conventional Commits, squash merges, release-please. See [CONTRIBUTING.md](CONTRIBUTING.md), [SECURITY.md](SECURITY.md) and [CHANGELOG.md](CHANGELOG.md).

## License

[MIT](LICENSE)
