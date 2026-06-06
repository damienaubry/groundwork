---
status: draft
type: exploration
target: docs/tech/scheduling.md
created: 2026-06-02
---

# Spike — better route optimization

> Draft. Will be promoted into a new `docs/tech/scheduling.md`, or abandoned if the spike doesn't pan out. See [README.md](README.md).

## 1. Context

The current engine assigns jobs greedily (nearest-next), which produces obviously bad routes when a technician's jobs cluster at opposite ends of the city. Dispatchers re-drag jobs manually a lot. Spiked two approaches over a day.

## 2. Options

- **A — 2-opt local search** on top of the greedy result. Cheap, no new deps, ~20% distance reduction on test data. Runs in the 30s debounce window (`kpis.md`).
- **B — OR-Tools VRP solver.** Better optima (~35%) but a heavyweight native dependency in `api/`, and solve times spike past the debounce window on busy days.

## 3. Decision / next step

Lean A: most of the benefit, none of the operational weight, and it respects the existing constraints (working window, max jobs/day from `kpis.md`). Promote into `docs/tech/scheduling.md` if a second day of testing holds up; otherwise abandon and revisit B at larger scale.

## 4. Open questions

- Does 2-opt stay inside the 30s debounce with 12 jobs × 50 technicians? Needs a load test.

---

### Lifecycle

- [ ] Reviewed
- [ ] Promoted into `docs/tech/scheduling.md` — or abandoned
