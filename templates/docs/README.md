# Documentation system

This `docs/` tree is the project's external memory. It exists so that an AI agent (and a human) can find the canonical answer to any question instead of guessing — and so that the answer has exactly one home.

Two rules make it work:

1. **One topic, one canonical file.** If a fact lives in two places, they will disagree. Link, don't duplicate.
2. **No `.md` at the repo root** except `README.md` and `CLAUDE.md`. Everything else lives here.

## Where things go

| You have… | Put it in… |
|---|---|
| An audit, dev plan, exploration, or one-shot prompt | `drafts/YYYY-MM-DD-title.md` |
| A cross-cutting architecture note | `tech/topic.md` |
| A structural decision (pattern, paradigm, "we chose X over Y") | `tech/decisions/NNNN-title.md` (numbered ADR) |
| A choice about a library / service / framework | `STACK/<tech>.md` |
| An operational procedure (how to deploy, rotate a key, restore a backup) | `ops/runbooks/topic.md` |
| A write-up after an incident | `ops/postmortems/YYYY-MM-DD-title.md` |
| A recurring how-to you'll repeat | `playbooks/topic.md` |
| A user-facing feature spec | `product/PILLAR.md` (UPPERCASE) |
| A business fact, number, or constraint | the right section of `business/` |
| A constant (ID, region, price, threshold) | `business/kpis.md` — the **SSoT** |
| Something obsolete you want to keep | `archive/YYYY-MM-title.md` |

## The folders

- **`business/`** — stable context that rarely changes. `overview.md` (what this is, who it's for) and **`kpis.md`**, the single source of truth for every constant. Code and other docs reference these; they don't redefine them.
- **`product/`** — one file per product pillar, named in `UPPERCASE`. Each follows `_TEMPLATE.md` (Live / Planned / Ideas / Metrics / Links). *(Omit this folder if you're not shipping a user-facing product.)*
- **`tech/`** — cross-cutting architecture. `decisions/` holds numbered ADRs (Architecture Decision Records): immutable once accepted, superseded by a new ADR rather than edited.
- **`ops/`** — how you run the thing. `runbooks/` for procedures, `postmortems/` for incident write-ups.
- **`playbooks/`** — recurring how-tos ("how to add a new tenant", "how to ship a feature").
- **`STACK/`** — one file per technology, recording why it was chosen and what was rejected. Stops the agent from re-litigating settled choices.
- **`drafts/`** — dated work-in-progress. The only place WIP is allowed. See [drafts/README.md](drafts/README.md).
- **`changelog/`** — one file per month, a journal of what changed. See [changelog/README.md](changelog/README.md).
- **`archive/`** — obsolete docs, preserved with a date. Never cited as a source of truth.

## Templates

Most folders ship a `_TEMPLATE.md` (product, tech/decisions, ops/runbooks, ops/postmortems, playbooks, STACK, changelog, drafts). Copy it; don't start from a blank file. `business/` ships concrete starter files (`overview.md`, `kpis.md`) and `archive/` ships a `README.md` instead. Uniform structure is what lets an agent skim a doc it's never seen and know where each thing is.

## The single source of truth

`business/kpis.md` is authoritative for constants. The discipline: **change the value there first, then update the code/docs that reference it in the same commit.** A new constant must exist in `kpis.md` before it is referenced anywhere. The `doc-keeper` subagent (if installed) checks this automatically.
