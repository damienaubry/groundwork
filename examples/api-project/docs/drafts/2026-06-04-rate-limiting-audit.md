---
status: ready-to-promote
type: audit
target: docs/tech/rate-limiting.md
created: 2026-06-04
---

# Audit — rate limiting

> Draft. Will be promoted into a new `docs/tech/rate-limiting.md`. See [README.md](README.md).

## 1. Context

We advertise per-tier rate limits (`kpis.md`: Standard 600/min, Partner+ 3,000/min) but no doc describes how they're actually enforced, and a partner reported sporadic `429`s well under their limit. Audited the implementation.

## 2. Findings

- **HIGH** — the limiter keys on API key alone, but the Redis counter uses a fixed-window of 60s aligned to the wall clock. A partner sending a burst at the window boundary can be limited at ~half their stated rate. `src/modules/auth/rate-limit.ts:41`.
- **MEDIUM** — the burst allowance from `kpis.md` is documented but not implemented; there's no burst bucket at all.
- **LOW** — `429` responses don't set `Retry-After`, so partners can't back off intelligently. `src/modules/auth/rate-limit.ts:58`.

## 3. Decision / next step

Switch to a sliding-window (or token-bucket) limiter that honors the burst column in `kpis.md`, and add `Retry-After`. Then promote this into `docs/tech/rate-limiting.md` as the canonical description.

## 4. Open questions

- None blocking. Token-bucket is the cleaner fit for the documented burst semantics.

---

### Lifecycle

- [x] Reviewed
- [ ] Promoted into `docs/tech/rate-limiting.md` (and changelog updated)
