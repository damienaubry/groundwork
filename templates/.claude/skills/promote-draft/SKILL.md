---
name: promote-draft
description: Drive a draft in docs/drafts/ to one of its three fates — promoted, archived, or abandoned — per the draft lifecycle. Use when a draft is ready to close.
argument-hint: "<draft-filename or path>"
allowed-tools: Read, Grep, Glob, Edit, Write, Bash
---

Take one draft to its fate. Never silently delete content.

1. Read the draft and its front matter (`target`, `status`, `type`).
2. Read the target doc so you understand where the content would land.
3. Propose a fate and wait for an explicit go (default: do nothing):
   - **Promoted** — fold the draft's content into the `target` doc, rewritten to fit that doc's structure (not pasted verbatim). Then archive or delete the draft.
   - **Archived** — `mv` the draft to `docs/archive/YYYY-MM-title.md` (a dated snapshot).
   - **Abandoned** — delete it.
4. On **promote**:
   - Integrate the content into the target.
   - **Verify** the promoted content now exists in the target *before* removing it from the draft.
   - Run the `/changelog-entry` skill (or add the entry) recording the promotion.
   - Move the draft to `archive/` (default) or delete it, as instructed.
5. On **archive / abandon**: `mv` or `rm`, then add a one-line changelog entry.

Rules: the date prefix never changes. Always update the changelog. Filesystem ops only — you do not `git commit` or `git rm`; a human handles git.
