# Changelog

A journal of what changed, written for humans and agents who weren't there. This is the project's running memory — not a git log (git records *every* commit; this records *what mattered, and why*).

## Format

- **One file per month:** `YYYY-MM.md` (e.g. `2026-06.md`). Copy [`_TEMPLATE.md`](_TEMPLATE.md) when a new month starts.
- **Newest entry on top**, within each file (anti-chronological).
- **One entry per work session**, not per file changed.
- **1–4 bullets** per entry. If you need more, you changed too much in one session, or it's actually two entries.

## An entry looks like

```markdown
## 2026-06-05 — Reworked the payments retry logic

- Switched from a fixed 3-attempt loop to exponential backoff with a 24h ceiling.
- Failed charges now surface in the admin queue instead of failing silently.
- Files: `backend/src/modules/billing/retry.ts`, `docs/tech/payments.md`
- Related: ADR 0007
```

- Title: present tense, under ~70 characters.
- Bullets: *why* and *what*, plus a `Files:` line with real, clickable paths.
- Link related ADRs / drafts / runbooks where relevant.

The `/changelog-entry` skill (if installed) writes these in the right place and format for you.

## Why bother

Solo + AI has no hallway conversations and no standup. Six weeks from now, neither you nor a fresh agent session will remember why the retry ceiling is 24h. The changelog is where that lives.
