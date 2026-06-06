# Helios — documentation

Workspace-level docs. Repo-specific docs live inside each repo (`api/docs/`, etc.). One topic, one canonical file.

| Folder | What's here |
|---|---|
| [business/](business/) | `overview.md` (what Helios is) · `kpis.md` (**SSoT**) |
| [drafts/](drafts/) | Dated WIP → promote / archive / abandon (90-day rule) |
| [changelog/](changelog/) | One file per month, newest on top |

This example focuses on the **multi-agent setup**: `AGENTS.md` is the real file, `CLAUDE.md` is a symlink to it, and `.cursor/rules/helios.mdc` points at it — one brain, three tools. See [../../../docs/advanced.md](../../../docs/advanced.md).
