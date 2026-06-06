# Constants & KPIs — single source of truth (SSoT)

> Authoritative for every constant. Change a value here *first*, then update referencing code in the same commit. New constants land here before being referenced anywhere.

## Infrastructure

| Constant | Value | Referenced by |
|---|---|---|
| Primary region | `us-east-1` | `backend/src/config/env.ts`, deploy runbook |
| Events bucket (cold storage) | `acme-events-archive` | rollup worker |

## Locale & currency

| Constant | Value | Notes |
|---|---|---|
| Default locale | `en-US` | |
| Default currency | `USD` | ISO 4217 |
| Money representation | integer **cents** | never floats |

## Pricing / plans

| Plan | Price (cents/mo) | Included events/mo | ID |
|---|---|---|---|
| Free | 0 | 10,000 | `plan_free` |
| Pro | 4,900 | 1,000,000 | `plan_pro` |
| Scale | 24,900 | 10,000,000 | `plan_scale` |

## Thresholds & limits

| Constant | Value | Why |
|---|---|---|
| Rollup interval | 1 hour | balance of freshness vs. write cost |
| Ingestion rate limit | 1,000 events/s per workspace | protects the write path |
| Free-tier hard cap | 10,000 events/mo | matches the Free plan above |
| Data retention (raw events) | 90 days | cost ceiling; aggregates kept indefinitely |

---

> Found a constant defined twice? That's drift — delete the copy, point it here.
