#!/usr/bin/env bash
# PreToolUse hook (matcher: Write|Edit). Blocks the agent from writing secret files.
# Secrets belong in your host's env / secret manager, never in the repo. The one
# exception is .env.example (a committed template with no real values).
#
# Project-agnostic. Always exits 0; the JSON does the blocking.

set -euo pipefail

file_path="$(jq -r '.tool_input.file_path // empty')"
[ -z "$file_path" ] && exit 0

base="$(basename "$file_path")"

# Allow the template explicitly.
case "$base" in
  .env.example|*.env.example) exit 0 ;;
esac

# Block real secret files.
case "$base" in
  .env|.env.*|*.env|*.pem|*.key|*.p12|*.pfx|credentials*|secrets*|*-keys.json|*-tokens.json)
    reason="Blocked: $base looks like a secret file. Put secrets in your host's environment / secret manager (Railway, Vercel, Supabase, …), never in the repo. .env.example (no real values) is fine."
    jq -nc --arg r "$reason" \
      '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"deny",permissionDecisionReason:$r}}'
    exit 0
    ;;
esac

exit 0
