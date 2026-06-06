# Constants & KPIs — single source of truth (SSoT)

> **This file is authoritative for every constant in the project.** IDs, regions, prices, thresholds, limits. Code and other docs reference these values; they do not redefine them.
>
> **The rule:** to change a value, change it *here first*, then update the code/doc that references it *in the same commit*. A new constant must exist here before it is referenced anywhere.

## Infrastructure

| Constant | Value | Referenced by |
|---|---|---|
| Primary region | `{{PRIMARY_REGION}}` | infra config, deploy runbook |
| Storage bucket | `{{BUCKET_NAME}}` | upload service |

## Locale & currency

| Constant | Value | Notes |
|---|---|---|
| Default locale | `{{DEFAULT_LOCALE}}` | e.g. `en-US` |
| Supported locales | `{{LOCALES}}` | |
| Default currency | `{{DEFAULT_CURRENCY}}` | ISO 4217 |
| Money representation | integer **cents** | never floats |

## Pricing / plans

| Plan | Price (cents) | ID |
|---|---|---|
| {{PLAN_1}} | {{PRICE_1_CENTS}} | `{{PLAN_1_ID}}` |

## Thresholds & limits

| Constant | Value | Why |
|---|---|---|
| {{LIMIT_NAME}} | {{LIMIT_VALUE}} | <why this value> |

---

> If you find the same constant defined in code or another doc, that's drift: delete the copy and point it here. The `doc-keeper` subagent checks for exactly this.
