# Helios — agent instructions

> Single source of truth for every AI agent that touches this workspace (Claude Code, Cursor, Codex). `CLAUDE.md` is a symlink to this file, and `.cursor/rules/helios.mdc` points here. Read it before acting.

Helios is a field-service scheduling product (dispatch, routing, technician mobile app). This folder is a **workspace container, not a git repo** — it holds three independent repos that deploy on their own.

> *This example ships only the workspace-level `docs/` brain (plus the `CLAUDE.md` → `AGENTS.md` symlink and the `.cursor/` pointer). The `api/`, `web/`, and `mobile/` repos below are illustrative — described to show the polyrepo shape, not included here.*

## Repos

| Folder | Role | Stack | Deploy |
|---|---|---|---|
| `api/` | REST API + scheduling engine | Node 22 · Express · Postgres | push to `main` → Railway |
| `web/` | Dispatcher web app | Next.js 15 | push to `main` → Vercel |
| `mobile/` | Technician app | Expo / React Native | EAS build (manual) |

Each repo has its own `AGENTS.md`/`CLAUDE.md` — read the repo's file before editing it.

**Polyrepo rules:**
- Every change belongs to exactly **one** repo. There are no cross-repo imports.
- Repos communicate only over the `api/` HTTP contract. `web/` and `mobile/` hold a typed client generated from the API's OpenAPI spec — regenerate it, don't hand-edit it.
- Run git from inside the repo you changed, never from this workspace root.

## Sources of truth

| Topic | File |
|---|---|
| Product context | [docs/business/overview.md](docs/business/overview.md) |
| Constants / SSoT | [docs/business/kpis.md](docs/business/kpis.md) |
| Doc index | [docs/README.md](docs/README.md) |

**Rule:** read the relevant doc before any non-trivial change.

## Doc architecture

Workspace-level docs in `docs/`. Drafts at `docs/drafts/YYYY-MM-DD-title.md` → Promoted / Archived / Abandoned (90-day rule). Changelog: one file per month, newest on top. No `.md` at the workspace root except `README.md` and `AGENTS.md`/`CLAUDE.md`.

## Working discipline

- **Doc-first.** Read before acting; if nothing covers it, say so and propose a doc.
- **After a change:** update the SSoT before referencing a constant; fix any doc the change made wrong; add a changelog entry.
- **No quality shortcuts.** Take the clean solution.

## Sensitive actions — humans only

A human commits, pushes, and deploys — **and here, push to `main` is a production deploy**, so this is doubly important. The agent does not run `git commit/push`, any deploy, `gh pr create`, or write secret files. `.env.example` is fine.

## House rules (non-negotiable)

1. Region `us-east-1`. Currency `USD`, integer cents.
2. **Never break the `api/` contract** — `web/` and `mobile/` depend on it; a broken response shape is broken dispatchers and technicians in the field.
3. No `any`, no `@ts-ignore`. Validate at boundaries.
