# Acme — overview

> Stable context. Read after `CLAUDE.md`.

## What it is

Acme is a product-analytics SaaS. Customers send us events from their apps via an SDK; we store them, roll them up hourly, and render funnels, retention curves, and dashboards. Think "a focused, affordable alternative to the big analytics suites".

## Who it's for

Small software teams (2–20 people) who want product metrics without standing up a data warehouse. The buyer is usually a founder or a lead engineer.

## How it makes money

Usage-based subscription, billed monthly per event volume. Three plans (see [kpis.md](kpis.md)). A free tier caps at a low monthly event count.

## Shape of the system

- `backend/` — ingestion endpoint (high write throughput), the REST API the dashboard calls, and BullMQ workers that roll raw events into hourly aggregates.
- `dashboard/` — the customer app (charts, funnels, settings, billing).
- `admin/` — staff-only: workspace lookup, plan overrides, impersonation for support.

Postgres is the only datastore (raw events + aggregates). See [../tech/](../tech/).

## Constraints

- Multi-tenant from day one — strict `workspace_id` isolation on every read.
- Region `us-east-1`. See [kpis.md](kpis.md) for all constants.

## Glossary

| Term | Means |
|---|---|
| Workspace | A customer's tenant. The isolation boundary. |
| Rollup | The hourly job that turns raw events into queryable aggregates. |
| Event volume | Billable unit: ingested events per month. |
