# Prompt — multi-agent audit (with adversarial verification)

For a thorough audit of real code (or docs). The structure matters: independent passes per dimension, then a skeptical second pass that tries to *refute* each finding, so plausible-but-wrong findings don't survive.

If your tool can spawn subagents, run the dimensions in parallel. If not, do them as sequential passes and be honest that they share context.

---

Audit `<target, e.g. backend/src/modules/billing>` against the conventions in `CLAUDE.md` and `docs/`.

**Pass 1 — find, one dimension at a time.** For each dimension below, list concrete findings with `file:line` and a severity (LOW / MEDIUM / HIGH / CRITICAL). Do not fix anything.

- Correctness & bugs
- Security (injection, authz, secret handling, input validation)
- Performance (N+1, missing indexes, unbounded work, blocking I/O)
- Type safety (`any`, unchecked inputs, missing validation at boundaries)
- Architecture alignment (does it match the docs / ADRs / module rules?)
- Doc/code drift (does the code contradict what `docs/` claims?)

**Pass 2 — refute.** For each finding from pass 1, argue the *opposite*: why might this not be a real problem? Default to "not a real issue" unless the evidence is solid. Drop any finding you can't defend after this pass.

**Output.** A table of surviving findings only: dimension · severity · `file:line` · one-line description · suggested fix. Then a short note on what you checked but found clean.

Read-only. Propose fixes; don't apply them.
