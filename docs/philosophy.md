# Philosophy

## The problem this solves

An AI coding agent has no memory between sessions. Each new session reconstructs your project from whatever it can read right now. That reconstruction is lossy, and the loss compounds:

- It re-derives a convention you already settled — differently this time.
- It contradicts a decision from three sessions ago, because that decision was never written anywhere it would look.
- It produces an audit or a plan and drops it into some `.md` file, which then sits there forever, half-true, until it actively misleads the *next* session.
- It runs an irreversible command because nothing stopped it.

This is **drift**. Over weeks, the code and the docs diverge, and every session pulls in a slightly different direction. A more capable model doesn't fix drift — it produces more, and more confident, divergence.

The fix isn't a smarter agent. It's giving the agent a project that is *legible*: one canonical place for every answer, a defined home for work-in-progress, executable versions of your recurring workflows, and hard stops on the things you never want automated.

## Four principles

### 1. The doc is the team's memory

When you build solo with an AI, there is no hallway conversation, no standup, no colleague who "remembers why". The documentation *is* the team's shared memory — its only external state. So the rule is strict: **if a decision worth keeping isn't written down, it didn't happen.** The next session will undo it, and it will be right to, because nothing told it otherwise.

This is why the changelog is a session journal, why decisions become ADRs, and why the SSoT exists. Not bureaucracy — survival, for a team whose memory is wiped between every session.

### 2. `CLAUDE.md` is a router, not a knowledge base

The instinct is to cram everything into `CLAUDE.md`. That fails two ways: it grows past what the agent will actually internalize, and it becomes a *second* copy of facts that live elsewhere, so it drifts.

Instead, `CLAUDE.md` opens with a **Sources of truth** table — topic → canonical file — and one instruction: *read the doc before you act.* It holds policy (how we work) and pointers (where things live), almost no facts. The facts live in `docs/`, each in exactly one place.

### 3. Drafts are first-class documents with a lifecycle

Most teams treat AI-generated audits and plans as disposable — except they never dispose of them. The markdown piles up and quietly rots.

Here, work-in-progress has one home (`docs/drafts/`), a mandatory creation-date prefix, and a **destination**. Every draft ends in one of three fates: **promoted** into a real doc, **archived** as a dated snapshot, or **abandoned**. A 90-day rule forces the question. The draft system is the single most distinctive piece of this method — see [draft-system.md](draft-system.md).

### 4. Guardrails are enforced, not requested

You can *write* "don't commit without asking" in your instructions. The agent will mostly comply — and then, some session, it won't, because the phrasing of a request talked it into it.

Prose is a request. A hook is a guarantee. The `.claude` tier blocks `git commit` / `push` / `deploy` and secret writes at the tool layer with a deterministic `deny`, regardless of how the task was phrased. The end-of-turn gate makes "it typechecks and lints" a precondition for finishing, not a hope.

> **Evidence this matters, from the real projects this was extracted from:** in one repo the rule "humans only commit/push" was written in prose — and that same repo's local settings *allow-listed* `git push`. The prose said one thing; the actual permission said another. With a hook, that contradiction is impossible. Prose drifts; enforcement doesn't.

## What this is not

- **Not a framework.** Nothing to install or import. It's files you copy and own.
- **Not process for its own sake.** Every piece earns its place by preventing a specific, observed failure mode.
- **Not aspirational.** The structure here is the intersection of what actually appears across several independent real projects — a monorepo SaaS, an API service, a multi-agent polyrepo. The advanced tier (hooks/skills/agents) is the most mature form, proven hardest in one of them; adopt it when you feel the pain it removes, not before.

## When to adopt which tier

- **Minimal** (`CLAUDE.md` + docs) — from day one of any project an agent touches. Near-zero cost, immediate coherence.
- **Full** (+ `.claude` hooks/skills/agents) — once the project is real enough that an accidental `git push` or a rotting draft would actually hurt.
- **Multi-agent** — when more than one tool reads the repo and you need them to share one brain.

Start minimal. Add tiers when the pain appears.
