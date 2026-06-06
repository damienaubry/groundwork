# Northwind API — overview

> Stable context. Read after `CLAUDE.md`.

## What it is

A REST API that exposes a wholesaler's catalog, stock levels, and order flow to partner systems (storefronts, ERPs, marketplaces). One service, one Postgres database. Partners authenticate with an API key and integrate against a stable, versioned contract.

## Who it's for

Integration engineers at partner companies. They are not us — they read our OpenAPI spec and build against it. This is why the API contract is treated as sacred (root §4).

## Why it exists

It replaces a nightly CSV export that partners used to scrape. Real-time stock and order status reduces oversell and support load.

## Shape of the system

- `src/modules/{products,orders,stock,auth}/` — each a vertical slice (schema, service, controller, routes, tests).
- Postgres for everything; Redis for rate-limit counters only.
- An OpenAPI spec generated from the Zod schemas is the published contract.

## Constraints

- **Backward compatibility.** External consumers mean breaking changes need versioning, not edits.
- Region `us-east-1`. Constants in [kpis.md](kpis.md).

## Glossary

| Term | Means |
|---|---|
| Partner | An external company consuming the API. |
| Contract | The published OpenAPI shape partners depend on. |
| SKU | A stock-keeping unit; the product identity partners reference. |
