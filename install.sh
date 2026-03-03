#!/bin/bash
# Install the Costco Claude skill globally.

set -e

SKILL_DIR="$HOME/.claude/skills"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$SCRIPT_DIR/skills/costco"
TARGET="$SKILL_DIR/costco"

mkdir -p "$SKILL_DIR"

if [ -e "$TARGET" ]; then
    echo "Removing existing skill at $TARGET"
    rm -rf "$TARGET"
fi

ln -sf "$SOURCE" "$TARGET"
echo "Installed: $TARGET -> $SOURCE"
echo ""
echo "The /costco skill is now available in Claude Code."
echo "Make sure costco-business-sdk is installed: pip install costco-business-sdk"
