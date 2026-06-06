# Constants & KPIs — single source of truth (SSoT)

> Authoritative for every constant. Change a value here *first*, then update referencing code in the same commit.

## Infrastructure

| Constant | Value | Referenced by |
|---|---|---|
| Primary region | `us-east-1` | `src/config/env.ts`, deploy runbook |
| Current API version | `v1` | route prefix, OpenAPI spec |

## Locale & currency

| Constant | Value | Notes |
|---|---|---|
| Default currency | `USD` | ISO 4217 |
| Money representation | integer **cents** | prices, order totals |

## Rate limits

| Tier | Requests/min | Burst | Key header |
|---|---|---|---|
| Standard | 600 | 60 | `X-Api-Key` |
| Partner+ | 3,000 | 300 | `X-Api-Key` |

## Thresholds & limits

| Constant | Value | Why |
|---|---|---|
| Max page size | 200 | bounds query cost |
| Order line items max | 500 | sane upper bound for one order |
| Idempotency key TTL | 24 h | dedupe retried order POSTs |

---

> Two definitions of the same constant = drift. Delete the copy, point it here.
