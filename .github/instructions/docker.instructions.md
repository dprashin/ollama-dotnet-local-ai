---
applyTo: "**/Dockerfile*,**/docker-compose*.yml,**/compose*.yml,**/.dockerignore"
---
# Docker instructions

- CPU-only: no GPU reservations or NVIDIA runtime.
- Ollama runs as a **private service**: no `ports:` mapping to the host in production compose; reachable only on an internal network by the API.
- Pin image tags (no `latest`); API image uses multi-stage build on `mcr.microsoft.com/dotnet/sdk:9.0` / `aspnet:9.0`.
- Run as a non-root user; read-only filesystem where possible; drop capabilities.
- Persist models in a named volume (`/root/.ollama`); pull `llama3.2:3b` via an init step, not baked into the image.
- Healthchecks for every service; `depends_on` with `condition: service_healthy`.
- Secrets via environment/`secrets:`; never in the Dockerfile, compose file or image layers. Commit `.env.example` only.
- Keep `.dockerignore` tight (bin, obj, .git, .env).
