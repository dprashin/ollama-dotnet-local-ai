# 0001. Use Ollama for local inference

- Status: Accepted
- Date: 2026-12-11

## Context

We want to teach and demonstrate running LLMs locally from C#, without cloud accounts, per-token cost, or sending data to third parties. Hardware is commodity CPU-only.

## Decision

Use [Ollama](https://ollama.com) in a Docker container as the local inference server, with `llama3.2:3b` as the default model. Ollama runs as a private service reachable only by the API.

## Consequences

- Positive: simple model management, REST API, small default model that runs on CPU, data stays local.
- Negative: CPU inference is slow; Ollama has no built-in authentication, so network isolation and the API layer are mandatory; model quality is limited by size.

## Alternatives considered

- llama.cpp server directly: more control, more setup.
- Cloud APIs (OpenAI/Azure): not local, cost, data leaves the machine.
- ONNX Runtime GenAI: .NET-native but narrower model/tooling support.

## Related

REQ-001, REQ-002, REQ-016
