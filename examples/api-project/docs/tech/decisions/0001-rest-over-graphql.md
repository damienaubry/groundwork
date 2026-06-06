# ADR 0001 — REST over GraphQL for the partner API

- **Status:** Accepted
- **Date:** 2026-04-28
- **Deciders:** API team

## Context

We're exposing catalog, stock, and orders to external partners. The integration audience is broad and not uniformly sophisticated — some partners are modern engineering teams, some are bolting this onto a legacy ERP. We need the contract to be easy to consume, cacheable at the edge, and stable.

## Decision

Expose a **REST API** with resource-oriented endpoints and an OpenAPI spec generated from our Zod schemas. Version via a URL prefix (`/v1`).

## Consequences

- Trivial for any partner to consume (curl, any HTTP client, codegen from OpenAPI).
- HTTP caching and rate limiting work naturally per endpoint.
- We accept over-fetching on some endpoints rather than giving partners arbitrary query power over our database.
- Schema-to-OpenAPI generation keeps the published contract honest with the code.

## Alternatives considered

- **GraphQL** — flexible for consumers, but it shifts query-cost control to the client (hard to rate-limit and cache fairly across untrusted partners), and the learning curve excludes some of our integration audience.
- **gRPC** — efficient, but a poor fit for heterogeneous external partners and browser-adjacent tooling.

## When to revisit

If we build a first-party, high-trust client (e.g. our own dashboard) that suffers badly from over-fetching across many resources, consider a GraphQL gateway *in front of* the REST services for that client only — without changing the partner contract.
