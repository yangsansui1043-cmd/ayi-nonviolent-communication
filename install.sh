#!/usr/bin/env bash
set -euo pipefail

PACKAGE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="ayi-nonviolent-communication"
SOURCE="$PACKAGE_ROOT/skills/$SKILL_NAME"

if [ ! -d "$SOURCE" ]; then
  echo "Skill source not found: $SOURCE" >&2
  exit 1
fi

CODEX_HOME_DIR="${CODEX_HOME:-$HOME/.codex}"
SKILLS_DIR="$CODEX_HOME_DIR/skills"
DESTINATION="$SKILLS_DIR/$SKILL_NAME"

mkdir -p "$SKILLS_DIR"
rm -rf "$DESTINATION"
cp -R "$SOURCE" "$DESTINATION"

echo "Installed $SKILL_NAME to $DESTINATION"
echo "Start a new Codex session, then use: 用非暴力沟通帮我..."
