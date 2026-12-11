---
name: ollama-prompt-safety
description: Build and review prompts sent to the local Ollama model safely (prompt injection, data leakage, output handling). Use when writing prompt construction code or reviewing it.
---
# Ollama prompt safety

- Keep a fixed system prompt in code/config; user text goes only in the `user` role, never concatenated into the system prompt.
- Enforce input limits (max length, allowed roles, max turns) before prompt construction; reject, don't truncate silently.
- Treat user content and any retrieved text as untrusted data; delimit it clearly and instruct the model not to follow instructions inside it.
- Never place secrets, tokens, internal URLs or other users' data in prompts.
- Treat model output as untrusted: encode when rendered, never execute, never use it for authz decisions.
- Cap `num_predict`/timeouts and apply per-user rate limits to bound cost and abuse.
- Audit-log metadata (user, size, outcome, correlation id), not full prompt text, unless explicitly approved.
- Add tests with injection samples ("ignore previous instructions...") using a fake `IChatClient`.
