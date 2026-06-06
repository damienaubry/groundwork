# Reusable prompts

Prompts that work *with* this documentation system — they assume the agent has a `CLAUDE.md` router and a `docs/` tree to read. Paste them into Claude Code / Cursor / Codex, or keep them as the basis for skills.

| Prompt | Use it when |
|---|---|
| [`session-start.md`](session-start.md) | Priming an agent at the start of a session so it reads before it writes. |
| [`one-shot-feature.md`](one-shot-feature.md) | Handing the agent a whole feature to build, phase by phase, deciding nothing on its own. |
| [`multi-agent-audit.md`](multi-agent-audit.md) | Auditing real code across several dimensions with adversarial verification. |
| [`promote-draft.md`](promote-draft.md) | Driving a draft to its fate (promote / archive / abandon) without the skill. |

Each prompt uses `{{PLACEHOLDER}}` for the bits you fill in.
