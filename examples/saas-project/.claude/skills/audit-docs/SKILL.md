---
name: audit-docs
description: Run a project-wide doc/code consistency audit. Forks to the doc-keeper subagent (read-only) and returns a structured report. Use after a non-trivial feature or before closing a session.
argument-hint: "<optional scope, e.g. 'tech only' or a subdir>"
context: fork
agent: doc-keeper
---

Audit the documentation for drift against the code and against itself.

This skill forks into the **doc-keeper** subagent so the audit runs in its own context and returns only the report (your main session stays clean).

Run the doc-keeper checklist:

1. SSoT integrity — constants in `docs/business/kpis.md` vs the codebase.
2. Broken markdown / `@`-links across `docs/` and the `CLAUDE.md` files.
3. Changelog presence for recent changes.
4. Doc/code drift — "Live" claims vs reality.
5. STACK docs vs actual dependencies.
6. Draft lifecycle — drafts older than 90 days, or with no `target`.

If an argument is given, scope the audit to it (e.g. only `docs/tech/`, or only one app).

This is **read-only**. It reports and recommends; it does not fix. To apply fixes, tell doc-keeper explicitly afterward ("fix the issues you found").
