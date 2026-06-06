#!/usr/bin/env bash
# PreToolUse hook (matcher: Bash). Deterministically blocks irreversible / shared-state
# commands so that a human — never the agent — commits, pushes, deploys, or destroys.
#
# It does not rely on the exit code: it prints a JSON permissionDecision of "deny",
# which Claude Code honors regardless of how the request was phrased. Always exits 0.
#
# To customize: edit BLOCK_PATTERN below. This file is project-agnostic — no paths inside.

set -euo pipefail

# The command Claude wants to run arrives as JSON on stdin: {"tool_input":{"command":"..."}}
command="$(jq -r '.tool_input.command // empty')"
[ -z "$command" ] && exit 0

# Commands that only a human may run. The (^|[[:space:];&|(]) prefix means it matches at the
# start, or after whitespace / ; & | ( — so it catches verbs buried inside a compound
# command like `foo && git push`.
BLOCK_PATTERN='(^|[[:space:];&|(])(git[[:space:]]+(commit|push|tag|rebase|cherry-pick)|git[[:space:]]+reset[[:space:]]+--hard|git[[:space:]]+branch[[:space:]]+-D|git[[:space:]]+checkout[[:space:]]+-|gh[[:space:]]+pr[[:space:]]+create|docker[[:space:]]+push|(vercel|railway|fly|netlify)[[:space:]]+(deploy|--prod|up)|(pnpm|npm|yarn|bun)[[:space:]]+(run[[:space:]]+)?deploy|rm[[:space:]]+-rf)'

if printf '%s' "$command" | grep -Eq "$BLOCK_PATTERN"; then
  reason='Blocked: commit / push / deploy / destructive commands are reserved for a human. Ask them to run it. (See CLAUDE.md "Sensitive actions".)'
  jq -nc --arg r "$reason" \
    '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"deny",permissionDecisionReason:$r}}'
  exit 0
fi

exit 0
