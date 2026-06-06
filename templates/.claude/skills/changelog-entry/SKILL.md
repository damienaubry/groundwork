---
name: changelog-entry
description: Add a today-dated entry to docs/changelog/YYYY-MM.md in the house format. Use at the end of any session that produced a change.
argument-hint: "<short title> (optional — will ask if empty)"
allowed-tools: Read, Edit, Write, Bash
---

Add a changelog entry for the work just done.

1. Get today's date: `date +%Y-%m-%d`.
2. Resolve the monthly file `docs/changelog/YYYY-MM.md`. If it doesn't exist, create it from `docs/changelog/_TEMPLATE.md` with the right `# Changelog — YYYY-MM` header.
3. Compose the entry:
   - **Title:** present tense, under ~70 chars. Use the argument if given; otherwise infer from the change (or ask).
   - **Bullets:** 1–4. Cover *why* and *what*. Include a `Files:` line with real, relative, clickable paths. Link any related ADR / draft / runbook.
   - You may run read-only `git status` / `git diff` to see what changed. Never commit.
4. Insert the new entry **newest-on-top**: directly under the `---` divider, above the most recent existing entry.
5. Read the file back to confirm the format is intact.

Rules: newest on top, max 4 bullets, real file references, no emojis, no commit prompts. One entry per work session — not per file.
