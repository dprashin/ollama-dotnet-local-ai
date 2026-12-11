---
name: create-issue
description: Draft a GitHub issue (epic, story, task, bug, spike) following this repo's templates, with REQ id, acceptance criteria and Definition of Done. Use when asked to write or file an issue.
---
# Create issue

1. Pick the type: epic, story, task, bug, spike (see `.github/ISSUE_TEMPLATE/`).
2. Title: `[Type] short imperative summary`.
3. Include: REQ id (from `docs/requirements.md`), parent epic/story, acceptance criteria as a checklist, Definition of Done.
4. Labels: one `type:*`, one `area:*`, one `priority:P0-P3`, `status:triage`. Set the milestone (M0-M5).
5. Present the draft to the user and wait for approval. Only then create it with `gh issue create`.
6. Never include secrets or personal data.
