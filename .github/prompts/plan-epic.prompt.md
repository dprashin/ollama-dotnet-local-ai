---
description: Break an epic into stories and tasks with acceptance criteria and REQ links
---
Plan the epic: ${input:epic:Epic title or issue number}

1. Read `docs/requirements.md`, `docs/architecture.md` and `docs/backlog-draft.md`.
2. List the REQ ids the epic covers; flag gaps.
3. Propose stories (user-story form) each with: REQ id, acceptance criteria (Given/When/Then), priority P0-P3, area label, milestone (M0-M5).
4. Split stories into tasks of at most one day.
5. Note risks, dependencies and any decision needing an ADR.
6. Output as Markdown ready to paste into issues. **Do not create issues** unless explicitly asked.
