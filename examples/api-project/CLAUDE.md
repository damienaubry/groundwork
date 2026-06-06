# Claude — Northwind API

> Instructions for the AI agent. Read at the start of every session.

Northwind is a B2B orders & inventory REST API. A single deployable service: it exposes products, orders, and stock levels to partner integrations, backed by Postgres. No frontend in this repo.

---

## 0. Sources of truth — check before acting

| Topic | File |
|---|---|
| Service context | [docs/business/overview.md](docs/business/overview.md) |
| Constants / SSoT | [docs/business/kpis.md](docs/business/kpis.md) |
| Decisions (ADRs) | [docs/tech/decisions/](docs/tech/decisions/) |
| Doc index | [docs/README.md](docs/README.md) |

**Rule:** read the relevant doc before any non-trivial change.

## 1. Doc architecture

All docs in `docs/`. Drafts at `docs/drafts/YYYY-MM-DD-title.md` → Promoted / Archived / Abandoned (90-day rule). Changelog: one file per month, newest on top. No `.md` at the repo root except `README.md` and `CLAUDE.md`.

## 2. Working discipline

- **Doc-first.** Read before acting; if nothing covers it, say so and propose a doc.
- **After a change:** update the SSoT (`kpis.md`) before referencing a constant; fix any doc the change made wrong; add a changelog entry.
- **No quality shortcuts.** Take the clean solution.

## 3. Sensitive actions — humans only

A human commits, pushes, and deploys. The agent does not run `git commit/push`, any deploy, `gh pr create`, `docker push`, `rm -rf`, or write secret files. `.env.example` is fine.

## 4. House rules (non-negotiable)

1. Region `us-east-1`. Currency `USD`, amounts in integer **cents**.
2. **API contract is sacred.** This API has external consumers. Never change a response shape or remove a field without a versioned, documented migration — a broken contract breaks partners in production.
3. Validate every request body and query param with Zod. No `any`, no `@ts-ignore`.
4. Every endpoint is authenticated (API key) and rate-limited.

## 5. Tooling

- **Skills:** `/ship-feature`, `/promote-draft`, `/changelog-entry`, `/audit-docs`.
- **Subagents:** `code-reviewer`, `doc-keeper`.
- **Hooks:** block dangerous bash + secret writes, format on edit, typecheck/lint gate at end of turn (`APPS="."` — single app).
