# groundwork

> *Lay the foundation your AI coding agents build on.*

**A documentation + governance system that gives AI coding agents the context they need to write coherent code — and the guardrails to keep you in control.**

![License: MIT](https://img.shields.io/badge/License-MIT-black.svg)
![Agents](https://img.shields.io/badge/agents-Claude_Code_·_Cursor_·_Codex-black.svg)
![Contents](https://img.shields.io/badge/contents-templates_·_docs_·_scripts-black.svg)
![No app code](https://img.shields.io/badge/app_code-none-black.svg)

> Templates, documentation, and an init script. No application code, no framework to install, no runtime. You copy a structure into your repo and your agents get smarter.

---

## The problem

AI coding agents (Claude Code, Cursor, Codex) are stateless between sessions. Every time you open a new one, it rediscovers your project from scratch — and rediscovery is lossy:

- It re-invents conventions you already settled, because nothing told it where the decision lives.
- It contradicts an architectural choice made three sessions ago, because that choice was never written down.
- It dumps a half-finished audit or plan into a random `.md` file that rots there forever.
- It happily runs `git push` or `vercel deploy` when you only wanted a diff.

The result is **drift**: the codebase and the docs slowly disagree, and each session pulls in a slightly different direction. Bigger models don't fix this — they just produce more confident incoherence.

## The solution

A small, opinionated structure that does four things, and nothing else:

1. **Gives the agent a map.** A root `CLAUDE.md` (and `AGENTS.md` for Cursor/Codex) that opens with a *Sources of truth* table — every topic points to its canonical doc — plus one rule: *read the doc before you act.*
2. **Gives the agent a place to put its own output.** Audits, plans, and one-shot prompts land in `docs/drafts/YYYY-MM-DD-title.md` and then must be **promoted, archived, or abandoned** — never left to rot. A 90-day rule enforces it.
3. **Makes recurring work executable.** Skills (`/ship-feature`, `/promote-draft`, `/changelog-entry`, `/audit-docs`) and subagents (`code-reviewer`, `doc-keeper`) turn how-tos into commands.
4. **Puts hard limits on irreversible actions.** Hooks block `git commit` / `push` / `deploy` and secret writes at the tool layer — not with a polite request the model can talk itself out of, but with a deterministic `deny`.

None of this is theoretical. It was extracted from real, multi-project use — the same skeleton appears across a monorepo SaaS, an API service, and a multi-agent polyrepo. See [docs/philosophy.md](docs/philosophy.md) for the why.

## Quick start

```bash
# 1. clone this repo  (replace <this-repo> with the actual clone URL)
git clone <this-repo> groundwork

# 2. run the init script against your project (interactive)
./groundwork/scripts/init.sh ~/code/my-project

# 3. answer the prompts (project name, tier), then open your project
#    with Claude Code / Cursor — the agent now reads CLAUDE.md on start.
```

Three tiers, opt in to what you want:

```bash
./scripts/init.sh ~/code/my-project --minimal      # CLAUDE.md + docs system only
./scripts/init.sh ~/code/my-project --full         # + .claude hooks/skills/agents
./scripts/init.sh ~/code/my-project --multi-agent  # + AGENTS.md + .cursor + symlink
```

Full walkthrough: [docs/getting-started.md](docs/getting-started.md).

## What's in here

```
groundwork/
├── templates/              # the building blocks
│   ├── CLAUDE.md.template          # the orchestrator (root agent file) — scaffolded
│   ├── CLAUDE.app.md.template      # per-app nested agent file — copy per app, by hand
│   ├── AGENTS.md.template          # agent-neutral variant (Cursor/Codex) — scaffolded (multi-agent)
│   ├── .cursorrules.template       # classic Cursor form (alt); init generates .cursor/rules/*.mdc
│   ├── docs/                       # the docs taxonomy + per-folder _TEMPLATE.md — scaffolded
│   │   ├── README.md               # how the docs system works (placement table)
│   │   ├── drafts/                 # the dated draft lifecycle
│   │   └── …                       # business / product / tech / ops / STACK / …
│   ├── prompts/                    # reusable agent prompts — paste-in library (not scaffolded)
│   └── .claude/                    # the tooling tier (opt-in) — scaffolded (--full)
│       ├── hooks/                  # deterministic guardrails
│       ├── agents/                 # code-reviewer, doc-keeper subagents
│       └── skills/                 # ship-feature, promote-draft, …
├── examples/               # filled, anonymized instances of the system
│   ├── saas-project/               # monorepo SaaS
│   ├── api-project/                # backend API service
│   └── multi-agent-project/        # polyrepo, Claude + Cursor + Codex
├── docs/                   # the why and the how, for this repo
│   ├── philosophy.md
│   ├── getting-started.md
│   ├── draft-system.md
│   └── advanced.md
└── scripts/
    └── init.sh             # scaffolds the structure into a project
```

The docs and agent-instruction templates each have a filled counterpart under `examples/` so you can see what they look like in practice. `examples/saas-project` also ships a filled `.claude/` tier (hooks, agents, skills) for the full setup.

## Philosophy

Four principles. The long version is in [docs/philosophy.md](docs/philosophy.md).

- **The doc is the team's memory.** If a decision isn't written down, it didn't happen — the next session will undo it. Solo + AI has no tribal knowledge to fall back on.
- **`CLAUDE.md` is a router, not a dumping ground.** It points to canonical docs and mandates reading them. It does not try to hold every fact itself.
- **Drafts are first-class documents with a lifecycle.** Agent-generated audits and plans get promoted into real docs, archived with a date, or deleted — but never left to rot.
- **Guardrails are enforced, not requested.** Anything irreversible (commit, push, deploy, secret writes) is blocked deterministically. Prose alone drifts; a hook does not.

## Examples

| Example | Shape | Shows |
|---|---|---|
| [`saas-project`](examples/saas-project) | Monorepo (backend + dashboard + admin) | The full tier: docs taxonomy, SSoT `kpis.md`, product pillars, draft lifecycle, and a filled `.claude/` (hooks/agents/skills) |
| [`api-project`](examples/api-project) | Single API service | Lean docs set, ADRs, changelog as a session journal |
| [`multi-agent-project`](examples/multi-agent-project) | Polyrepo | One brain (`AGENTS.md`) feeding Claude, Cursor, and Codex via symlink + `.cursor/rules` |

## Contributing

This repo is templates, docs, and one script — never application code. New templates and examples are welcome as long as they stay anonymized (no real product names, domains, keys, or business logic). See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE).
