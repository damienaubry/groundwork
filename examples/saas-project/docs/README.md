# Acme — documentation

Index of this project's docs. One topic, one canonical file. No `.md` at the repo root except `README.md` and `CLAUDE.md`.

| Folder | What's here |
|---|---|
| [business/](business/) | `overview.md` (what Acme is) · `kpis.md` (**SSoT** — every constant) |
| [product/](product/) | One file per pillar. So far: `BILLING.md` |
| [tech/decisions/](tech/decisions/) | ADRs. So far: `0001-postgres-as-the-only-datastore.md` |
| [drafts/](drafts/) | Dated WIP → promote / archive / abandon (90-day rule) |
| [changelog/](changelog/) | One file per month, newest on top |

This is the **full-tier** example: alongside the docs it ships a filled `.claude/` (hooks, agents, skills, `settings.json`) and a nested `backend/CLAUDE.md`. It's still partial on the docs side — a real Acme would also have `ops/`, `playbooks/`, `STACK/`, and `archive/` (all present in the template, see `templates/docs/`).
