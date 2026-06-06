# Getting started

Five minutes from clone to a project your agent reads on every session.

## 1. Get the repo

```bash
git clone <this-repo> groundwork
cd groundwork
```

## 2. Run init against your project

```bash
./scripts/init.sh /path/to/your/project
```

`init.sh` is interactive: it asks for your project name and which tier to install, then scaffolds the structure and substitutes placeholders. It never overwrites an existing file unless you pass `--force`.

Pick a tier:

```bash
./scripts/init.sh /path/to/project --minimal      # CLAUDE.md + docs/ system
./scripts/init.sh /path/to/project --full         # + .claude/ hooks, skills, agents
./scripts/init.sh /path/to/project --multi-agent  # + AGENTS.md + .cursor + symlink
```

(`--full` implies everything in `--minimal`; `--multi-agent` can be combined with either.)

## 3. Fill in the placeholders

The scaffold drops real files with two kinds of fill-in token:

- `{{UPPER_SNAKE}}` — a value you replace globally. `init.sh` substitutes only `{{PROJECT_NAME}}` for you; fill the rest by hand (a project-wide find-and-replace).
- `<short hint>` — inline guidance inside the doc `_TEMPLATE.md` files (e.g. `<why this value>`); fill it in once as you write that doc.

Start with:

- `CLAUDE.md` — the Sources-of-truth table, the multi-app list, the house rules.
- `docs/business/overview.md` — what the project is.
- `docs/business/kpis.md` — your constants (the SSoT).

### Placeholder reference

These are the main `CLAUDE.md` / `AGENTS.md` placeholders. The per-doc `_TEMPLATE.md` files (kpis, pillars, ADRs, runbooks, …) carry their own tokens inline.

| Placeholder | Meaning |
|---|---|
| `{{PROJECT_NAME}}` | Your project / product name |
| `{{PROJECT_PITCH}}` | One-line description |
| `{{APP_NAME}}`, `{{APP_1}}`, `{{APP_1_ROLE}}`, … | App folders and their roles (monorepo/polyrepo) |
| `{{PRIMARY_REGION}}` | Default cloud region |
| `{{DEFAULT_LOCALE}}` | e.g. `en-US` |
| `{{DEFAULT_CURRENCY}}` | ISO 4217, e.g. `USD` |
| `{{APP_STACK}}`, `{{APP_DEV_COMMAND}}`, … | Per-app stack and commands |

## 4. If you installed the `.claude` tier

- The hooks are shell scripts; `init.sh` makes them executable. They need `jq` on your PATH (`brew install jq` / `apt install jq`).
- Open `.claude/hooks/post-format.sh` and `.claude/hooks/stop-checks.sh` and edit the small **config block** at the top: your app folder names, your formatter (biome/prettier), your package runner (pnpm/npm/…), and which npm scripts count as the gate.
- The block lists in `block-dangerous-bash.sh` and `block-secrets.sh` work out of the box; tweak only if your project has its own deploy verbs.
- Restart Claude Code in the project so it picks up `.claude/settings.json`.

## 5. Verify it works

- Open the project with Claude Code or Cursor. The agent should read `CLAUDE.md` at session start.
- (Full tier) Ask the agent to run `git commit -m test`. The hook should deny it.
- (Full tier) Ask the agent to write a file with a deliberate type error, then end the turn. The Stop gate should block until it's fixed.

## What gets created

```
your-project/
├── CLAUDE.md                      # minimal/full tier (in multi-agent: a symlink to AGENTS.md)
├── AGENTS.md                      # (multi-agent tier) the real agent file
├── .cursor/rules/<slug>.mdc       # (multi-agent tier) thin pointer to CLAUDE.md
├── .claude/                       # (full tier) hooks, skills, agents, settings.json
└── docs/
    ├── README.md
    ├── business/{overview,kpis}.md
    ├── product/_TEMPLATE.md
    ├── tech/decisions/_TEMPLATE.md
    ├── ops/{runbooks,postmortems}/_TEMPLATE.md
    ├── playbooks/_TEMPLATE.md
    ├── STACK/_TEMPLATE.md
    ├── drafts/{README,_TEMPLATE}.md
    ├── changelog/{README,_TEMPLATE}.md
    └── archive/README.md
```

> Prefer Cursor's classic single-file form? `templates/.cursorrules.template` is provided as an alternative — copy it to `.cursorrules` yourself. `init.sh` generates the modern `.cursor/rules/*.mdc` form, which Cursor now favors.

See a fully filled version under [`examples/saas-project`](../examples/saas-project).

Next: [draft-system.md](draft-system.md) for the lifecycle that makes this more than a folder layout, and [advanced.md](advanced.md) for multi-agent, hooks, and customization.
