#!/bin/bash
# Installs all skills from this repo into ~/.claude/skills/
# Idempotent: running twice does not overwrite or duplicate existing skills.
# Skills already present are reported as SKIP; new skills are reported as INSTALLED.

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
SKILLS_SRC="$SCRIPT_DIR/skills"
SKILLS_DST="$HOME/.claude/skills"

if [ ! -d "$SKILLS_SRC" ]; then
  echo "ERROR: $SKILLS_SRC does not exist. Run this script from the claude-skills repo root."
  exit 1
fi

mkdir -p "$SKILLS_DST"

installed=0
skipped=0
for skill in "$SKILLS_SRC"/*/; do
  name="$(basename "$skill")"
  if [ -d "$SKILLS_DST/$name" ]; then
    echo "SKIP (exists):    $name"
    skipped=$((skipped + 1))
  else
    cp -r "$skill" "$SKILLS_DST/$name"
    echo "INSTALLED:        $name"
    installed=$((installed + 1))
  fi
done

total=$(find "$SKILLS_SRC" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')
echo ""
echo "Done. $total skill(s) processed: $installed installed, $skipped skipped."
echo "Skills directory: $SKILLS_DST"
