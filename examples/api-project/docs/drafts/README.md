# Drafts

This is the only place work-in-progress is allowed: audits, dev plans, explorations, one-shot prompts, spec sketches — anything an agent or a human produces that isn't yet a settled doc.

Drafts are **first-class documents with a lifecycle.** They are not a graveyard.

## Naming

```
docs/drafts/YYYY-MM-DD-title.md
```

- The date prefix is **mandatory** and is the **creation date**. It never changes, even when you edit the file later.
- Use a short kebab-case title: `2026-06-05-payments-rework-plan.md`.
- A draft can also be a folder (`YYYY-MM-DD-title/`) when it carries assets (mockups, screenshots, a spec + a prompt).

## Front matter

Every draft starts from [`_TEMPLATE.md`](_TEMPLATE.md), which carries:

```yaml
---
status: draft        # draft | in-review | ready-to-promote
type: audit          # audit | plan | exploration | prompt | spec
target: docs/tech/payments.md   # where its content is destined to land
---
```

`target` matters: it's the contract for promotion. A draft with no destination is a draft that will rot.

## The three fates

A draft never just sits there. It ends in exactly one of:

| Fate | What happens |
|---|---|
| **Promoted** | Its content is folded into the `target` doc (rewritten to fit, not pasted). The draft is then deleted, or moved to `archive/` if the working history is worth keeping. A changelog entry records it. |
| **Archived** | The draft is moved verbatim to `docs/archive/YYYY-MM-title.md`. Use this for work that's a useful historical snapshot but won't become a live doc. |
| **Abandoned** | Deleted without remorse. Use this for explorations that led nowhere. |

The `/promote-draft` skill (if installed) walks this for you: it reads the draft, finds the target, proposes a fate, waits for your go, then integrates + updates the changelog.

## The 90-day rule

A draft that hasn't moved in **90 days** must be processed — promoted, archived, or abandoned. Stale drafts are the early symptom of doc drift. The `doc-keeper` subagent flags them; if you're doing it by hand, sweep this folder monthly.

> Rule of thumb: if you can't say which of the three fates a draft is heading toward, it's already rotting.
