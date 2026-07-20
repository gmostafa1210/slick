#!/usr/bin/env bash
# Install the slick skill for Claude Code (personal scope by default).
# Usage:
#   ./install.sh            # personal:  ~/.claude/skills/slick
#   ./install.sh --project  # project:   ./.claude/skills/slick
set -euo pipefail

SCOPE_DIR="$HOME/.claude/skills"
if [[ "${1:-}" == "--project" ]]; then
  SCOPE_DIR=".claude/skills"
fi

SRC="$(cd "$(dirname "$0")" && pwd)/SKILL.md"
DEST="$SCOPE_DIR/slick"

if [[ ! -f "$SRC" ]]; then
  echo "error: SKILL.md not found next to this script ($SRC)" >&2
  exit 1
fi

mkdir -p "$DEST"
cp "$SRC" "$DEST/SKILL.md"

echo "Installed slick -> $DEST/SKILL.md"
echo "Restart Claude Code, then run /skills to confirm, and /slick to activate."
