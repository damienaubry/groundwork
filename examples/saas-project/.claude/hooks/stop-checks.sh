#!/usr/bin/env bash
# Stop hook. End-of-turn quality gate. For each app the agent touched this turn
# (markers left by post-format.sh), run the configured npm scripts. If any fail,
# block the turn so the agent must fix before finishing. Skips entirely when
# nothing was touched, so conversational turns stay instant.
# Always exits 0 — the JSON {decision:"block"} is what gates, not the exit code.
#
# Portable: uses $CLAUDE_PROJECT_DIR. Configure the block below.

set -euo pipefail

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
MARKER_PREFIX="/tmp/$(basename "$PROJECT_DIR")-touched"

# ── config ───────────────────────────────────────────────────────────────────
PKG_RUNNER="pnpm"          # pnpm | npm | yarn | bun
CHECKS="typecheck lint"    # npm scripts to run — each is skipped if the app doesn't define it
# ─────────────────────────────────────────────────────────────────────────────

shopt -s nullglob
markers=( "${MARKER_PREFIX}"-* )
[ ${#markers[@]} -eq 0 ] && exit 0

failures=""
for marker in "${markers[@]}"; do
  app="${marker#"${MARKER_PREFIX}"-}"
  rm -f "$marker"
  dir="$PROJECT_DIR"; [ "$app" != "root" ] && dir="$PROJECT_DIR/$app"
  [ -f "$dir/package.json" ] || continue
  for check in $CHECKS; do
    # only run a script the app actually declares
    grep -q "\"$check\"[[:space:]]*:" "$dir/package.json" || continue
    if ! out="$( cd "$dir" && "$PKG_RUNNER" "$check" 2>&1 )"; then
      failures="${failures}"$'\n\n'"## ${app}: \`${PKG_RUNNER} ${check}\` failed"$'\n'"${out}"
    fi
  done
done

if [ -n "$failures" ]; then
  reason="Quality gate failed before the turn could end. Fix these, then finish:${failures}"
  jq -nc --arg r "$reason" '{decision:"block",reason:$r}'
  exit 0
fi

exit 0
