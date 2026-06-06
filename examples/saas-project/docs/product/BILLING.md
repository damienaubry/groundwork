# BILLING

> Product pillar. Five sections, in order.

## 1. Live

- Three plans (Free / Pro / Scale) defined in `kpis.md`, synced to Stripe Products at deploy.
- Stripe Checkout for upgrades; the customer portal handles card changes and cancellations.
- Usage metering: the rollup worker emits a daily `events_ingested` count per workspace to a `usage_records` table.
- Hard cap enforced on the Free tier: ingestion returns `429` once a workspace passes its monthly included events.

## 2. Planned

- **P0** — Usage-based overage billing on Pro/Scale (charge per million events above the included amount). See draft `2026-06-03-usage-based-pricing-plan.md`.
- **P1** — Annual plans with a discount.
- **P2** — Invoicing for Scale customers who can't pay by card.

## 3. Ideas

- Spend alerts ("you're at 80% of your included events").
- A self-serve "estimate my bill" calculator on the marketing site.

## 4. Metrics

- MRR, conversion Free→Pro, involuntary churn (failed payments). Targets in [../business/kpis.md](../business/kpis.md).

## 5. Links

- ADRs: [0001-postgres-as-the-only-datastore](../tech/decisions/0001-postgres-as-the-only-datastore.md)
- Drafts: `docs/drafts/2026-06-03-usage-based-pricing-plan.md`
