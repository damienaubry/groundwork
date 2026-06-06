# Prompt — session start (doc-first priming)

Use this to open a session so the agent grounds itself before touching anything.

---

Before doing anything else:

1. Read `CLAUDE.md` at the repo root, and the `<app>/CLAUDE.md` for the app I name below.
2. From the "Sources of truth" table, read the docs relevant to this task: {{TASK_AREA}}.
3. Check `docs/drafts/` for any open draft related to {{TASK_AREA}} — if one exists, it's the most recent thinking; read it.

Then tell me, in 3–5 bullets:

- What the docs say is the current state of {{TASK_AREA}}.
- Any constraint from `docs/business/kpis.md` that bounds this task.
- Anything the docs *don't* cover that you'd need a decision on.

Do not propose code yet. I want to confirm we share the same picture first.

The task: {{TASK_DESCRIPTION}}
