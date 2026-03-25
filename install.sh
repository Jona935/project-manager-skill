#!/usr/bin/env bash
# install.sh — Project Manager + Context Keeper skills installer
# Works on Windows (Git Bash / WSL), macOS, and Linux

set -e

SHARED_KB="${HOME}/.claude/projects/shared-kb"

echo "Installing project-manager-skill toolkit..."
echo ""

# ── project-manager ──────────────────────────────────────────────────────────
PM_SRC="skills/project-manager.md"
PM_DEST_DIR="${HOME}/.claude/skills/project-manager"
PM_DEST="${PM_DEST_DIR}/SKILL.md"

if [ ! -f "$PM_SRC" ]; then
  echo "Error: $PM_SRC not found. Run this script from the repo root."
  exit 1
fi

mkdir -p "$PM_DEST_DIR"
cp "$PM_SRC" "$PM_DEST"
echo "  ✓ project-manager installed: $PM_DEST"

# ── context-keeper ────────────────────────────────────────────────────────────
CK_SRC="skills/context-keeper.md"
CK_JS_SRC="skills/context-keeper-remind.js"
CK_DEST_DIR="${HOME}/.claude/skills/context-keeper"
CK_DEST="${CK_DEST_DIR}/SKILL.md"
CK_JS_DEST="${CK_DEST_DIR}/remind.js"

if [ ! -f "$CK_SRC" ]; then
  echo "Error: $CK_SRC not found. Run this script from the repo root."
  exit 1
fi

mkdir -p "$CK_DEST_DIR"
cp "$CK_SRC" "$CK_DEST"
cp "$CK_JS_SRC" "$CK_JS_DEST"
echo "  ✓ context-keeper installed: $CK_DEST"
echo "  ✓ context-keeper hook script: $CK_JS_DEST"

# ── Shared knowledge base ─────────────────────────────────────────────────────
mkdir -p "${SHARED_KB}/patterns"
mkdir -p "${SHARED_KB}/solutions"
mkdir -p "${SHARED_KB}/decisions"
echo "  ✓ Shared KB ready: $SHARED_KB"
echo "      patterns/   — reusable patterns by tech stack"
echo "      solutions/  — bug fixes and non-obvious solutions"
echo "      decisions/  — architectural decisions by project"

# ── Hook configuration reminder ───────────────────────────────────────────────
echo ""
echo "  ⚠️  Hook setup required (one-time manual step):"
echo "     Add the following to ~/.claude/settings.json:"
echo ""
echo '     "hooks": {'
echo '       "Stop": [{"hooks": [{"type": "command", "command": "echo '"'"'\\n📸 CONTEXT-KEEPER: Ejecuta /context-keeper al inicio de la próxima sesión.'"'"'}]}]},'
echo '       "PostToolUse": ['
echo '         {"matcher": "Write", "hooks": [{"type": "command", "command": "node ~/.claude/skills/context-keeper/remind.js"}]},'
echo '         {"matcher": "Edit",  "hooks": [{"type": "command", "command": "node ~/.claude/skills/context-keeper/remind.js"}]}'
echo '       ]'
echo '     }'
echo ""
echo "     Or run: /update-config in Claude Code for guided setup."

echo ""
echo "Installation complete."
echo ""
echo "Usage:"
echo "  /project-manager               — start a new project session"
echo "  /project-manager resume <name> — resume from last context snapshot"
echo "  /context-keeper                — save or restore session context manually"
echo "  /context-keeper save           — save current session snapshot"
