# Contributing

Thanks for considering a contribution. This repo has an unusual constraint that keeps it useful: **it contains no application code.** Only templates, documentation, and one shell script.

## What belongs here

- **Templates** (`templates/`) — files that get copied into a user's project. Use `{{PLACEHOLDER}}` for anything project-specific.
- **Examples** (`examples/`) — filled, **anonymized** instances of the templates, so people can see the real shape.
- **Docs** (`docs/`) — the why and the how of the system itself.
- **The init script** (`scripts/init.sh`) — kept simple and POSIX-friendly. No build step, no dependencies beyond `bash`, `cp`, `sed`, `find`.

## What does not belong here

- React components, API routes, database schemas, business logic — anything that is *an application* rather than *a template for documenting one*.
- Real product names, domains, customer data, revenue figures, API keys, or infrastructure identifiers. If you're porting a pattern from a real project, strip it first (see below).
- Heavy frameworks or generators. The whole point is that you can read every file in an afternoon.

## Anonymization checklist

Before opening a PR, scan your changes for:

- [ ] Product / company / brand names → replace with `{{PROJECT_NAME}}` (templates) or an obviously-fake name like `Acme` / `Northwind` (examples).
- [ ] Domains → use the reserved `.example` TLD (`acme.example`).
- [ ] Personal names, emails, absolute home paths (`/Users/...`, `/home/...`).
- [ ] Secret values, env-var values, connection strings, bucket names, account IDs.
- [ ] Hardcoded hex colors, proprietary font names, or other brand tokens.

## Conventions

- **Two fill-in notations, used consistently:**
  - `{{UPPER_SNAKE_CASE}}` — a value you replace globally (e.g. `{{PROJECT_NAME}}`). Use this for anything that recurs or that `init.sh` might substitute. List new ones where relevant in [docs/getting-started.md](docs/getting-started.md).
  - `<short hint>` — an inline "write this here" guidance token inside a doc `_TEMPLATE.md`, filled once by hand. Not a global token.
  - Never mix casings for the same concept (`{{TITLE}}`, not also `{{Title}}`).
- **Filled examples:** the docs and agent-instruction templates each have a filled counterpart under `examples/`. The `.claude/` tooling tier and `prompts/` are concrete (near-zero placeholders) and are shown in `templates/` and documented in [docs/advanced.md](docs/advanced.md); `examples/saas-project` ships a filled `.claude/` so the full tier has a counterpart too.
- **One change, one concern:** a template change and its example update belong in the same PR.
- **Shell:** run `shellcheck scripts/init.sh` and any hook you touch before submitting.

## Proposing a new template or example

Open an issue first describing the pattern and which real-world shape it generalizes. Patterns that already appear in two or more independent projects are the strongest candidates — this repo is for *proven* conventions, not aspirational ones.
