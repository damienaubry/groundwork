# Claude — Acme

> Instructions for the AI agent. Read at the start of every session. When working in `<app>/`, also read `<app>/CLAUDE.md`.

Acme is a product-analytics SaaS for small software teams: it ingests events, rolls them up, and shows funnels and retention. Monorepo: an ingestion + API backend, a customer dashboard, and an internal admin.

---

## 0. Sources of truth — check before acting

| Topic | File |
|---|---|
| Product / business context | [docs/business/overview.md](docs/business/overview.md) |
| Constants / SSoT | [docs/business/kpis.md](docs/business/kpis.md) |
| Architecture + ADRs | [docs/tech/](docs/tech/) · [docs/tech/decisions/](docs/tech/decisions/) |
| Product pillars | [docs/product/](docs/product/) |
| Doc index | [docs/README.md](docs/README.md) |

**Rule:** read the relevant doc before any non-trivial change. No parallel invention, no silent contradiction with the docs.

---

## 1. Doc architecture (strict)

All docs in `docs/`. Drafts at `docs/drafts/YYYY-MM-DD-title.md` → Promoted / Archived / Abandoned (90-day rule). Changelog: one file per month, newest on top. No `.md` at the repo root except `README.md` and `CLAUDE.md`. Full rules: [docs/README.md](docs/README.md).

## 2. Working discipline

- **Doc-first.** Search and read before acting; if no doc covers it, say so and propose one.
- **After a change:** fix any doc the change made wrong; update `docs/business/kpis.md` before the code that references a constant; add a `docs/changelog/` entry.
- **No quality shortcuts.** Take the clean solution; don't offer a faster-but-dirtier plan B.

## 3. Sensitive actions — humans only

A human commits, pushes, and deploys — never the agent. Hooks enforce this (see `.claude/`). Do not run `git commit/push/tag/rebase/reset --hard`, any deploy, `gh pr create`, `docker push`, `rm -rf`, or write secret files (`.env`, `*.pem`, `*.key`). `.env.example` is fine.

## 4. House rules (non-negotiable)

1. Region `us-east-1` everywhere. Default locale `en-US`. Currency `USD`, amounts in integer **cents**.
2. Before proposing a tech not in `docs/STACK/`, check it isn't a "Rejected alternative".
3. No `any`, no `@ts-ignore`. Validate external input with Zod at every boundary.
4. Multi-tenant: every query is scoped by `workspace_id`. No cross-workspace reads, ever.

## 5. Multi-app structure

| Folder | Role | Conventions |
|---|---|---|
| `backend/` | Event ingestion + REST API + rollup jobs | [backend/CLAUDE.md](backend/CLAUDE.md) |
| `dashboard/` | Customer-facing Next.js app | dashboard/CLAUDE.md |
| `admin/` | Internal staff back-office | admin/CLAUDE.md |

> This example ships only `backend/` (with its filled [backend/CLAUDE.md](backend/CLAUDE.md)) to demonstrate the nested per-app pattern; `dashboard/` and `admin/` follow the same shape.

## 6. Tooling

- **Skills:** `/ship-feature`, `/promote-draft`, `/changelog-entry`, `/audit-docs`.
- **Subagents:** `code-reviewer`, `doc-keeper`.
- **Hooks:** block dangerous bash + secret writes, format on edit, typecheck/lint gate at end of turn.
