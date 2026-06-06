# Claude — Acme · backend

> Read alongside the root [../CLAUDE.md](../CLAUDE.md). This file only covers `backend/`.

## Stack

- Node 22 (ESM) · Express 5 · PostgreSQL · Drizzle ORM · BullMQ (rollup jobs) · Zod

## Conventions

- Module-oriented domains: `src/modules/<domain>/{schema,types,service,controller,routes,__tests__}`.
- A module never reads another module's tables — it calls that module's service.
- Controllers are thin (parse, call service, respond). All logic lives in services.
- Services are pure and transaction-composable; errors are typed (`AppError` subclasses), never bare `throw new Error`.
- Every query is scoped by `workspace_id` (see root §4).

## Forbidden

- `any`, `// @ts-ignore`
- raw SQL string interpolation (use Drizzle / parameterized queries)
- secrets in code or logs
- `try/catch` in controllers (let `asyncHandler` + the error middleware handle it)

## Hook surface

- format on edit: `biome format --write`
- end-of-turn gate: `pnpm typecheck && pnpm lint`

## Commands

```bash
pnpm dev          # run locally on :4000
pnpm test         # vitest, real Postgres (testcontainers)
pnpm typecheck
```
