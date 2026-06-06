# ADR 0001 — Postgres as the only datastore

- **Status:** Accepted
- **Date:** 2026-05-12
- **Deciders:** founding team

## Context

Acme stores two very different things: a high-volume stream of raw events (write-heavy, append-only) and rolled-up aggregates (read-heavy, queried by the dashboard). The obvious instinct is a specialized columnar store (ClickHouse) for events plus Postgres for everything else.

At our current scale (low millions of events/day across all workspaces) a second datastore is operational overhead we can't justify: another thing to provision, back up, monitor, and reason about for tenant isolation.

## Decision

Use **PostgreSQL as the only datastore.** Raw events in a partitioned table (by day), aggregates in regular tables written by the rollup worker. Use `BRIN` indexes on the time column and table partitioning to keep event queries cheap.

## Consequences

- One thing to operate, back up, and secure. Tenant isolation logic lives in one place.
- Rollups must do the heavy lifting the dashboard would otherwise ask of a columnar store — fine, because the dashboard only ever reads aggregates.
- We accept that very large customers could outgrow this.

## Alternatives considered

- **ClickHouse for events** — best-in-class for this workload, but a second datastore with its own ops burden and a separate isolation model. Premature at our scale.
- **A managed analytics warehouse (BigQuery/Snowflake)** — great for ad-hoc analysis, wrong for low-latency per-workspace dashboard reads, and per-query pricing is unpredictable.

## When to revisit

When a single workspace's raw-event table exceeds ~500M rows/month, or p95 dashboard query latency crosses 500ms despite tuned rollups. Then reconsider ClickHouse for the events tier only.
