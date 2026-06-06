#!/usr/bin/env bash
# init.sh — scaffold the groundwork structure into a project.
#
#   ./scripts/init.sh <target-dir> [tier] [options]
#
# Tiers (default: minimal, or asked interactively if none given):
#   --minimal       CLAUDE.md + docs/ system
#   --full          + .claude/ hooks, skills, agents, settings.json
#   --multi-agent   + AGENTS.md (real) + CLAUDE.md symlink + .cursor/rules pointer
#                   (combine with --full for both)
#
# Options:
#   --name "Project Name"   project name (default: target dir basename; else asked)
#   --force                 overwrite existing files (default: skip them)
#   -h, --help              this help
#
# No dependencies beyond bash, cp, sed, find. The .claude hooks need `jq` at runtime.

set -euo pipefail

# ── locate the templates dir (relative to this script) ───────────────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TPL="$SCRIPT_DIR/../templates"

# ── args ─────────────────────────────────────────────────────────────────────
TARGET=""; NAME=""; FORCE=0
WANT_FULL=0; WANT_MULTI=0; TIER_SET=0
# "minimal" is the absence of --full and --multi-agent: docs/ + a CLAUDE.md, nothing else.

usage() { sed -n '2,/^set -euo/p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//; /^set -euo/d'; exit "${1:-0}"; }

while [ $# -gt 0 ]; do
  case "$1" in
    --minimal)     TIER_SET=1 ;;
    --full)        WANT_FULL=1;    TIER_SET=1 ;;
    --multi-agent) WANT_MULTI=1;   TIER_SET=1 ;;
    --name)        shift; NAME="${1:-}" ;;
    --force)       FORCE=1 ;;
    -h|--help)     usage 0 ;;
    -*)            echo "Unknown option: $1" >&2; usage 1 ;;
    *)             if [ -z "$TARGET" ]; then TARGET="$1"; else echo "Unexpected arg: $1" >&2; usage 1; fi ;;
  esac
  shift
done

[ -d "$TPL" ] || { echo "error: templates dir not found at $TPL" >&2; exit 1; }

# ── target dir ───────────────────────────────────────────────────────────────
if [ -z "$TARGET" ]; then
  printf 'Target project directory [.]: '; read -r TARGET || true
  TARGET="${TARGET:-.}"
fi
mkdir -p "$TARGET"
TARGET="$(cd "$TARGET" && pwd)"

# ── tier (interactive if none passed) ────────────────────────────────────────
if [ "$TIER_SET" -eq 0 ]; then
  echo "Which tier?"
  echo "  1) minimal       — CLAUDE.md + docs/"
  echo "  2) full          — + .claude hooks/skills/agents"
  echo "  3) multi-agent   — + AGENTS.md + .cursor (single brain for Claude/Cursor/Codex)"
  echo "  4) full + multi-agent"
  printf 'Choice [1]: '; read -r choice || true
  case "${choice:-1}" in
    1) : ;;  # minimal — docs + CLAUDE.md only (no extra flags needed)
    2) WANT_FULL=1 ;;
    3) WANT_MULTI=1 ;;
    4) WANT_FULL=1; WANT_MULTI=1 ;;
    *) echo "Invalid choice." >&2; exit 1 ;;
  esac
fi
# --full implies the docs base; --multi-agent can stand alone or pair with --full.

# ── project name ─────────────────────────────────────────────────────────────
if [ -z "$NAME" ]; then
  default_name="$(basename "$TARGET")"
  printf 'Project name [%s]: ' "$default_name"; read -r NAME || true
  NAME="${NAME:-$default_name}"
fi
SLUG="$(printf '%s' "$NAME" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]\{1,\}/-/g; s/^-//; s/-$//')"

# ── helpers ──────────────────────────────────────────────────────────────────
# copy_file SRC DEST  — copy unless DEST exists (without --force). Substitutes {{PROJECT_NAME}}.
copy_file() {
  local src="$1" dest="$2"
  if [ -e "$dest" ] && [ "$FORCE" -eq 0 ]; then
    echo "  skip (exists): ${dest#"$TARGET"/}"; return
  fi
  mkdir -p "$(dirname "$dest")"
  sed "s/{{PROJECT_NAME}}/$NAME/g" "$src" > "$dest"
  echo "  write: ${dest#"$TARGET"/}"
}

# copy_tree SRC_DIR DEST_DIR  — recurse, skipping existing files.
copy_tree() {
  local src="$1" dest="$2" f rel
  find "$src" -type f | while IFS= read -r f; do
    rel="${f#"$src"/}"
    copy_file "$f" "$dest/$rel"
  done
}

echo
echo "Scaffolding '$NAME' into $TARGET"
echo

# ── always: docs/ tree ───────────────────────────────────────────────────────
echo "docs/"
copy_tree "$TPL/docs" "$TARGET/docs"

# ── agent instruction file ───────────────────────────────────────────────────
if [ "$WANT_MULTI" -eq 1 ]; then
  echo "AGENTS.md (+ CLAUDE.md symlink + .cursor)"
  copy_file "$TPL/AGENTS.md.template" "$TARGET/AGENTS.md"
  # CLAUDE.md as a symlink to AGENTS.md (so every agent reads one file)
  if [ -e "$TARGET/CLAUDE.md" ] && [ "$FORCE" -eq 0 ]; then
    echo "  skip (exists): CLAUDE.md"
  else
    ( cd "$TARGET" && rm -f CLAUDE.md && ln -s AGENTS.md CLAUDE.md )
    echo "  symlink: CLAUDE.md -> AGENTS.md"
  fi
  # .cursor/rules pointer (.mdc with frontmatter)
  mdc="$TARGET/.cursor/rules/$SLUG.mdc"
  if [ -e "$mdc" ] && [ "$FORCE" -eq 0 ]; then
    echo "  skip (exists): .cursor/rules/$SLUG.mdc"
  else
    mkdir -p "$TARGET/.cursor/rules"
    cat > "$mdc" <<EOF
---
description: $NAME — agent rules (pointer to CLAUDE.md)
globs:
alwaysApply: true
---

Read CLAUDE.md at the repo root — it is the single source of truth for
architecture, conventions, and commands. Follow it.

- Doc-first: read the relevant doc under docs/ before any non-trivial change.
- No \`any\`, no \`@ts-ignore\`. Validate inputs at boundaries.
- Humans only commit, push, and deploy — never run git commit/push or a deploy.
- Drafts go in docs/drafts/YYYY-MM-DD-title.md; promote, archive, or abandon them.
- Run typecheck and lint before considering a change done.
EOF
    echo "  write: .cursor/rules/$SLUG.mdc"
  fi
else
  echo "CLAUDE.md"
  copy_file "$TPL/CLAUDE.md.template" "$TARGET/CLAUDE.md"
fi

# ── full tier: .claude/ ──────────────────────────────────────────────────────
if [ "$WANT_FULL" -eq 1 ]; then
  echo ".claude/ (hooks, skills, agents, settings.json)"
  copy_tree "$TPL/.claude" "$TARGET/.claude"
  chmod +x "$TARGET"/.claude/hooks/*.sh 2>/dev/null || true
  echo "  (made hooks executable)"
fi

# ── done ─────────────────────────────────────────────────────────────────────
echo
echo "Done. Next:"
echo "  1. Open $TARGET/CLAUDE.md and fill in the {{PLACEHOLDER}} values."
echo "  2. Edit docs/business/overview.md and docs/business/kpis.md (your SSoT)."
if [ "$WANT_FULL" -eq 1 ]; then
  echo "  3. Edit the config blocks in .claude/hooks/post-format.sh and stop-checks.sh."
  echo "     Make sure 'jq' is installed (brew install jq), then restart your agent."
fi
echo
echo "See the filled example at: $(cd "$SCRIPT_DIR/.." && pwd)/examples/"
