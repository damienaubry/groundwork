# Constants & KPIs — single source of truth (SSoT)

> Authoritative for every constant. Change a value here *first*, then update referencing code in the same commit.

## Infrastructure

| Constant | Value | Referenced by |
|---|---|---|
| Primary region | `us-east-1` | `api/src/config/env.ts` |
| API contract version | `v1` | OpenAPI spec, generated clients |

## Locale & currency

| Constant | Value | Notes |
|---|---|---|
| Default currency | `USD` | integer cents |

## Scheduling

| Constant | Value | Why |
|---|---|---|
| Working day window | 08:00–18:00 | bounds route optimization |
| Max jobs per technician/day | 12 | engine constraint |
| Route re-optimize debounce | 30 s | avoid thrashing on rapid edits |

---

> Same constant in two places = drift. Delete the copy, point it here.
