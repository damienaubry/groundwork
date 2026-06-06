---
status: in-review
type: plan
target: docs/product/BILLING.md
created: 2026-06-03
---

# Usage-based overage billing

> Draft. Will be promoted into `docs/product/BILLING.md` (Live section) once shipped. See [README.md](README.md).

## 1. Context

Pro and Scale have included event volumes (1M and 10M/mo). Today, exceeding them does nothing — we eat the cost. We want to charge for overage instead of forcing an upgrade, so heavy months are revenue, not loss.

## 2. Proposal

- Add a Stripe metered price to the Pro and Scale products: `$X per 1M events` above the included amount.
- The rollup worker already writes daily `events_ingested` per workspace. At end of billing period, sum the overage and report a usage record to Stripe's metered subscription item.
- Surface projected overage in the dashboard billing page so it's never a surprise.

Open: the per-million price. Finance to confirm; must land in `kpis.md` before code references it.

## 3. Decision / next step

Approved in principle. Blocked on the overage price (a new constant). Once set, this is a `/ship-feature` of the metering→Stripe reporting job.

## 4. Open questions

- Do we cap overage (a spend ceiling) to protect customers from runaway bills? Lean yes.

---

### Lifecycle

- [x] Reviewed
- [ ] Promoted into `docs/product/BILLING.md` (and changelog updated)
