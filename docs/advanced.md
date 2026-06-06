# Advanced patterns

Everything beyond the minimal docs tier. Adopt these when the matching pain appears.

## Multi-agent: one brain, many tools

If Claude Code, Cursor, and Codex all read your repo, the danger is three slightly different sets of instructions. Solve it by keeping **one real file** and pointing the others at it.

```
AGENTS.md              ← the real file (the canonical instructions)
CLAUDE.md              → symlink to AGENTS.md
.cursor/rules/*.mdc    → thin pointer: "read CLAUDE.md, it's the source of truth"
```

Set up by hand:

```bash
# AGENTS.md is the real file (from AGENTS.md.template)
ln -s AGENTS.md CLAUDE.md          # Claude Code reads the same content
```

`init.sh --multi-agent` does this for you and drops a `.cursor/rules/` pointer. The Cursor rule stays deliberately thin (`alwaysApply: true`, a few lines) so there's no second copy of the rules to drift — it just redirects to the canonical file.

In a **polyrepo** (a workspace folder that isn't itself a git repo, holding several independent repos), put an `AGENTS.md` at the workspace root describing the system map and the cross-repo contract, and one in each repo for its own rules. The rule "every change belongs to exactly one repo; repos talk over their public API, never cross-repo imports" goes in the root file.

## Hooks: deterministic guardrails

The four hooks and what they enforce:

| Hook | Event | Effect |
|---|---|---|
| `block-dangerous-bash.sh` | PreToolUse · Bash | Denies `git commit/push/tag/rebase/cherry-pick`, `reset --hard`, `branch -D`, `checkout -`, a known set of deploy verbs (`vercel/railway/fly/netlify`, `pnpm/npm/yarn/bun [run] deploy`), `gh pr create`, `docker push`, `rm -rf`. |
| `block-secrets.sh` | PreToolUse · Write\|Edit | Denies writes to `.env`, `*.pem`, `*.key`, `*.p12`, `*.pfx`, `credentials*`, `secrets*`, `*-keys.json`, `*-tokens.json` (allows `.env.example`). |
| `post-format.sh` | PostToolUse · Edit\|Write | Formats the edited file; marks which app was touched. |
| `stop-checks.sh` | Stop | Runs typecheck + lint for touched apps; blocks the turn if they fail. |

Design notes worth knowing:

- **The JSON does the blocking, not the exit code.** A PreToolUse hook prints `{"hookSpecificOutput":{"permissionDecision":"deny",...}}` and exits 0. This is what makes the block unconditional — the agent can't talk its way past a `deny`.
- **The marker-file pattern** keeps turns fast. `post-format` touches `/tmp/<proj>-touched-<app>`; `stop-checks` consumes those markers and only checks apps that actually changed. A conversational turn that edited nothing runs zero checks.
- **Portability.** All wiring uses `$CLAUDE_PROJECT_DIR`. The only per-project edits are the small config blocks at the top of `post-format.sh` and `stop-checks.sh` (app names, formatter, package runner, gate scripts). Requires `jq`.

To extend the bash block list, edit `BLOCK_PATTERN` in `block-dangerous-bash.sh` — it matches a verb anywhere in a compound command (`foo && git push` is caught).

## Subagents: separate build from audit

Two subagents, run in their own context so they don't clutter your main session:

- **`code-reviewer`** (read-only, opus) — after a non-trivial change, before you call it done. Security / performance / type-safety / architecture-alignment, with `file:line` and severity. Never edits.
- **`doc-keeper`** (sonnet) — the engine behind `/audit-docs`. Checks SSoT integrity, broken links, missing changelog entries, doc/code drift, stale drafts.

The pattern generalizes: a *builder* context and an independent *auditor* context catch different things than one context doing both.

## Skills: make recurring work executable

A skill is a documented workflow the agent can invoke as a command. The four shipped here:

- `/changelog-entry` — appends a properly-formatted entry.
- `/promote-draft` — drives a draft to its fate.
- `/audit-docs` — forks to `doc-keeper` for a consistency audit.
- `/ship-feature` — walks the feature playbook in order, doc updates included.

When a `docs/playbooks/` how-to gets run often enough, promote it to a skill — same content, now executable.

## The SSoT discipline

`docs/business/kpis.md` is authoritative for every constant. The rule that makes it real: **change the value there first, then update referencing code in the same commit**, and a new constant must exist there *before* it's referenced. `doc-keeper` enforces this by grepping for values defined in two places. The payoff: "what's the retry ceiling / the price of the Pro plan / the region?" always has exactly one answer.

## Customizing the system

- **Not a monorepo?** Delete §6 of `CLAUDE.md` and set `APPS="."` in the hooks.
- **No product?** Drop `docs/product/`.
- **Different language than English?** The templates are English; translate the prose, keep the structure — the taxonomy and the lifecycle are language-independent (they're proven in both English and French projects).
- **Don't want enforcement yet?** Run `--minimal`. The docs system stands on its own; add `.claude/` later.

The structure is a starting point, not scripture. Cut what you don't need — but cut it deliberately, and write down why in an ADR.
