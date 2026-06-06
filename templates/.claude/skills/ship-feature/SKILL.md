---
name: ship-feature
description: Walk the feature-shipping playbook in strict order for a new module or a non-trivial feature. Keeps the steps — and the doc updates — from being skipped.
argument-hint: "<module name or feature description>"
allowed-tools: Read, Grep, Glob, Edit, Write, Bash
---

Ship a feature end to end, in order. The value is the *order* and the *don't-skip-the-docs* discipline — adapt the concrete steps to your stack.

> Customize this for your project: the steps below are a generic backend-feature skeleton. If you have a detailed playbook (e.g. in `docs/playbooks/` or an `ARCHITECTURE.md`), point this skill at it and follow that instead.

1. **Read the references.** Existing similar code, the relevant `docs/`, and the SSoT (`docs/business/kpis.md`). Don't invent conventions that already exist.
2. **Data / schema.** Define it. New constants go in `kpis.md` *first*.
3. **Migration.** Generate/author it. Do not run it against a shared/prod database — that's a human action.
4. **Types & validation.** Types plus input validation at every boundary.
5. **Logic / service layer.** Pure, testable, composable. Typed errors, no swallowed failures.
6. **Surface (API route / UI).** Thin. Logic stays in the service.
7. **Mount / wire it up.** One place, one line where possible.
8. **Tests.** Real tests against the real thing where feasible — don't mock away the core logic.
9. **Wire the next layer** (e.g. dashboard) only if asked.
10. **Docs.** Update the relevant doc(s) and the SSoT; run `/changelog-entry`.

After step 8, suggest a `code-reviewer` pass. After step 10, suggest `/audit-docs`.

Throughout: honor the house rules in `CLAUDE.md` (type safety, i18n, no quality shortcuts). You do not commit, push, migrate prod, or deploy.
