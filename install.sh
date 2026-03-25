#!/usr/bin/env bash
# install.sh — Project Manager Skill installer
# Works on Windows (Git Bash / WSL), macOS, and Linux

set -e

SKILL_SRC="skills/project-manager.md"
SKILL_DEST_DIR="${HOME}/.claude/skills/project-manager"
SKILL_DEST="${SKILL_DEST_DIR}/SKILL.md"
SHARED_KB="${HOME}/.claude/projects/shared-kb"

echo "Installing project-manager skill..."

# --- Skill file ---
if [ ! -f "$SKILL_SRC" ]; then
  echo "Error: $SKILL_SRC not found. Run this script from the repo root."
  exit 1
fi

mkdir -p "$SKILL_DEST_DIR"
cp "$SKILL_SRC" "$SKILL_DEST"
echo "  ✓ Skill installed: $SKILL_DEST"

# --- Shared knowledge base ---
mkdir -p "${SHARED_KB}/patterns"
mkdir -p "${SHARED_KB}/solutions"
mkdir -p "${SHARED_KB}/decisions"
echo "  ✓ Shared KB ready: $SHARED_KB"
echo "      patterns/   — reusable patterns by tech stack"
echo "      solutions/  — bug fixes and non-obvious solutions"
echo "      decisions/  — architectural decisions by project"

echo ""
echo "Installation complete."
echo ""
echo "Usage:"
echo "  /project-manager               — start a new project session"
echo "  /project-manager resume <name> — resume from last context snapshot"
