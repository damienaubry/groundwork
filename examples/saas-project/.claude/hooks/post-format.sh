#!/usr/bin/env bash
# PostToolUse hook (matcher: Edit|Write). Two jobs, both non-blocking:
#   1. Format the file the agent just edited, so its output matches house style at once.
#   2. Leave a marker recording which app was touched, so the Stop hook only checks
#      what actually changed (fast turns, no whole-repo typecheck every time).
# Always exits 0 — formatting never fails a turn.
#
# Portable: uses $CLAUDE_PROJECT_DIR. Configure the block below for your repo.

set -euo pipefail

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
MARKER_PREFIX="/tmp/$(basename "$PROJECT_DIR")-touched"

# ── config (tuned for Acme: 3 apps, Biome via pnpm) ──────────────────────────
APPS="backend dashboard admin"
FORMAT_CMD="pnpm exec biome format --write {file}"
# Only format/track these extensions.
EXTS="ts tsx js jsx mjs cjs json css scss md"
# ─────────────────────────────────────────────────────────────────────────────

file_path="$(jq -r '.tool_input.file_path // empty')"
[ -z "$file_path" ] && exit 0

ext="${file_path##*.}"
case " $EXTS " in *" $ext "*) ;; *) exit 0 ;; esac

rel="${file_path#"$PROJECT_DIR"/}"
app=""
for a in $APPS; do
  if [ "$a" = "." ]; then app="root"; break; fi
  case "$rel" in "$a"/*) app="$a"; break ;; esac
done
[ -z "$app" ] && exit 0

touch "${MARKER_PREFIX}-${app}" 2>/dev/null || true

cmd="${FORMAT_CMD//\{file\}/$file_path}"
( cd "$PROJECT_DIR" && eval "$cmd" ) >/dev/null 2>&1 || true

exit 0
