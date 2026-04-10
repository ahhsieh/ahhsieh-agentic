#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

usage() {
  echo "Usage: $0 <agent-framework> <skill-name> [--commit]"
  echo ""
  echo "Copies a skill from your personal skills directory to this repo."
  echo "  <agent-framework>  Framework name used as path segment (e.g. 'factory' -> ~/.factory/skills/)"
  echo "  <skill-name>       Name of the skill directory"
  echo "  --commit           Also git add and commit the skill"
  exit 1
}

if [ $# -lt 2 ]; then
  usage
fi

FRAMEWORK="$1"
SKILL_NAME="$2"
DO_COMMIT=false
if [ "${3:-}" = "--commit" ]; then
  DO_COMMIT=true
fi

PERSONAL_SKILLS_DIR="$HOME/.$FRAMEWORK/skills"
REPO_SKILLS_DIR="$SCRIPT_DIR/skills"

SOURCE="$PERSONAL_SKILLS_DIR/$SKILL_NAME"
DEST="$REPO_SKILLS_DIR/$SKILL_NAME"

if [ ! -d "$SOURCE" ]; then
  echo "Error: Skill '$SKILL_NAME' not found at $SOURCE" >&2
  exit 1
fi

mkdir -p "$DEST"
cp -r "$SOURCE"/. "$DEST"/
echo "Copied $SOURCE -> $DEST"

if [ "$DO_COMMIT" = true ]; then
  git -C "$SCRIPT_DIR" add "skills/$SKILL_NAME"
  git -C "$SCRIPT_DIR" commit -m "Add/update skill: $SKILL_NAME (from .$FRAMEWORK)"
  echo "Committed skills/$SKILL_NAME"
fi
