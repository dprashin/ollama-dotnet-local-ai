---
name: adr-writer
description: Write an Architecture Decision Record in docs/adr using the MADR-style format. Use when a significant technical decision is made or changed.
---
# ADR writer

- File: `docs/adr/NNNN-kebab-title.md`, next sequential number, never renumber.
- Sections: `# NNNN. Title`, Status (Proposed/Accepted/Superseded by NNNN), Date, Context, Decision, Consequences (positive/negative), Alternatives considered, Related (REQ ids, issues).
- One decision per ADR; keep under one page; superseding ADRs link both ways.
- Commit as `docs(adr): <title>` and link the issue with `Closes #n`.
