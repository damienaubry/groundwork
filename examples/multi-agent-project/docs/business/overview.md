# Helios — overview

> Stable context. Read after `CLAUDE.md` / `AGENTS.md`.

## What it is

Helios schedules field work: a dispatcher assigns jobs to technicians, the engine optimizes routes, and technicians see their day and update job status from a mobile app. Three independent apps around one API.

## Who it's for

Small service businesses (HVAC, plumbing, solar install) with 5–50 technicians. The dispatcher is the daily web user; the technician is the mobile user.

## Why a polyrepo

The three apps have different release cadences and owners (the mobile app ships through app-store review; the web app deploys continuously). Keeping them as independent repos lets each move at its own pace. The cost — no shared imports — is paid back by a hard, typed API contract.

## Shape of the system

- `api/` — the brain: scheduling engine, data, and the HTTP contract everything else consumes.
- `web/` — dispatcher console (drag-jobs-to-technicians, live map).
- `mobile/` — technician app (today's route, job status, photos).

`web/` and `mobile/` each carry a generated client from the API's OpenAPI spec.

## Constraints

- The API contract is the integration seam — see the non-negotiables in `AGENTS.md`.
- Region `us-east-1`. Constants in [kpis.md](kpis.md).

## Glossary

| Term | Means |
|---|---|
| Job | A unit of scheduled work assigned to a technician. |
| Dispatch | Assigning jobs to technicians for a day. |
| Route | The ordered set of a technician's jobs, optimized by the engine. |
