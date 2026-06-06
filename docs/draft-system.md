# The draft system

This is the part most people don't have, and the reason the rest holds together. It's worth understanding in full.

## The failure it prevents

Ask an agent to "audit the billing module" or "plan the migration" and you get a wall of markdown. It's useful *now*. So you keep it — in `notes.md`, or `BILLING_AUDIT.md` at the repo root, or wherever. Three weeks later the code has moved on, the document hasn't, and it's now a confident, detailed, **wrong** description of your system. The next agent session reads it and builds on a false premise.

The document was never bad. It just had no lifecycle. It couldn't be anything other than permanent.

## The model

Every piece of work-in-progress is a **draft**, and a draft is a document *in transit* — it is always heading somewhere.

```
            ┌─────────────┐
   create → │   drafts/   │ → one of three fates
            └─────────────┘
                  │
      ┌───────────┼───────────┐
      ▼           ▼           ▼
   PROMOTED    ARCHIVED   ABANDONED
   (folded     (dated      (deleted)
    into a      snapshot)
    real doc)
```

### Creation

```
docs/drafts/YYYY-MM-DD-title.md
```

- The **date prefix is the creation date** and never changes — not even when you edit the file later. It tells you, at a glance, how old the thinking is. (This is also what the 90-day rule keys off.)
- Front matter declares a **`target`** — the doc this content is destined to become part of. A draft with no target is a draft that will rot; the target is the promise that it won't.

```yaml
---
status: draft        # draft | in-review | ready-to-promote
type: audit          # audit | plan | exploration | prompt | spec
target: docs/tech/billing.md
created: 2026-06-05
---
```

### The three fates

| Fate | When | What happens |
|---|---|---|
| **Promoted** | The work is settled and belongs in the permanent docs. | Its content is *rewritten* into the `target` doc to fit that doc's structure (not pasted). The draft is then deleted, or moved to `archive/` if the working notes are worth keeping. A changelog entry records it. |
| **Archived** | It's a useful historical snapshot but won't become a live doc (a plan you executed, a strategy you pivoted away from). | Moved verbatim to `docs/archive/YYYY-MM-title.md`. Immutable from then on. |
| **Abandoned** | It led nowhere. | Deleted, without ceremony. |

The key discipline on **promote**: verify the content actually landed in the target *before* you remove it from the draft. Never let content evaporate in the move.

### The 90-day rule

A draft that hasn't changed fate in 90 days **must be processed**. Not "should" — must. Stale drafts are the leading indicator of doc drift, and the date prefix makes them trivial to spot. The `doc-keeper` subagent flags them automatically; without it, sweep `docs/drafts/` once a month.

> Litmus test: for any draft, you should be able to name which of the three fates it's heading toward. If you can't, it's already rotting — process it now.

## Doing it by hand vs. with the skill

- **By hand:** create from `docs/drafts/_TEMPLATE.md`; when ready, move/fold it yourself and add a changelog line. Use the [`promote-draft` prompt](../templates/prompts/promote-draft.md).
- **With the skill:** `/promote-draft <file>` reads the draft, finds the target, proposes a fate, waits for your go, integrates, and updates the changelog — without ever committing to git (that stays human).

## Why this specific shape

- **Dated, not versioned** — you want to know *when* the thinking happened, not a meaningless v1/v2.
- **One folder** — WIP has exactly one home, so it's never scattered and never mistaken for settled docs.
- **A required destination** — forces the question "where does this end up?" at creation, which is when it's cheap to answer.
- **A hard expiry** — without a deadline, "I'll clean it up later" is a lie. 90 days makes it a rule.
