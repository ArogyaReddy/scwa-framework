#!/bin/bash
# install.sh — SCWA Framework v2.0 One-Command Installer
# Run from inside the unzipped scwa-framework/ directory:
#   chmod +x install.sh && ./install.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo ""
echo "╔══════════════════════════════════════════════════════╗"
echo "║         SCWA Framework v2.0 — Fresh Install          ║"
echo "╚══════════════════════════════════════════════════════╝"
echo ""

# ── CONFIRM ────────────────────────────────────────────────
echo "This will ERASE your existing ~/.claude directory."
read -p "Type YES to confirm and install: " CONFIRM
if [ "$CONFIRM" != "YES" ]; then
  echo "Aborted. Nothing changed."
  exit 0
fi

# ── ERASE ──────────────────────────────────────────────────
echo ""
echo "Step 1/6 — Erasing ~/.claude..."
rm -rf "$CLAUDE_DIR"

# ── STRUCTURE ──────────────────────────────────────────────
echo "Step 2/6 — Creating directory structure..."
mkdir -p "$CLAUDE_DIR/skills/karpathy-guard"
mkdir -p "$CLAUDE_DIR/skills/spec-architect"
mkdir -p "$CLAUDE_DIR/skills/systematic-debug"
mkdir -p "$CLAUDE_DIR/skills/tdd-enforcer"
mkdir -p "$CLAUDE_DIR/skills/code-reviewer"
mkdir -p "$CLAUDE_DIR/skills/fullstack-builder"
mkdir -p "$CLAUDE_DIR/skills/defect-hunter"
mkdir -p "$CLAUDE_DIR/skills/pre-build-architect"
mkdir -p "$CLAUDE_DIR/agents"
mkdir -p "$CLAUDE_DIR/commands"
mkdir -p "$CLAUDE_DIR/hooks"

# ── COPY FILES ─────────────────────────────────────────────
echo "Step 3/6 — Installing files..."

cp "$SCRIPT_DIR/global-claude/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"

for skill in karpathy-guard spec-architect systematic-debug tdd-enforcer \
             code-reviewer fullstack-builder defect-hunter pre-build-architect; do
  cp "$SCRIPT_DIR/skills/$skill/SKILL.md" "$CLAUDE_DIR/skills/$skill/SKILL.md"
done

for agent in navigator builder debugger reviewer architect qa-agent; do
  cp "$SCRIPT_DIR/agents/$agent.md" "$CLAUDE_DIR/agents/$agent.md"
done

for cmd in plan spec chunk verify update debug ai-review brainstorm retrospective goal; do
  cp "$SCRIPT_DIR/commands/$cmd.md" "$CLAUDE_DIR/commands/$cmd.md"
done

cp "$SCRIPT_DIR/hooks/pre-tool-use.sh"  "$CLAUDE_DIR/hooks/pre-tool-use.sh"
cp "$SCRIPT_DIR/hooks/post-tool-use.sh" "$CLAUDE_DIR/hooks/post-tool-use.sh"
cp "$SCRIPT_DIR/hooks/session-end.sh"   "$CLAUDE_DIR/hooks/session-end.sh"
chmod +x "$CLAUDE_DIR/hooks/"*.sh

# ── SETTINGS.JSON ──────────────────────────────────────────
echo "Step 4/6 — Writing settings.json (hook registration)..."
cat > "$CLAUDE_DIR/settings.json" << 'SETTINGS'
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "bash ~/.claude/hooks/pre-tool-use.sh"
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "bash ~/.claude/hooks/post-tool-use.sh"
          }
        ]
      }
    ],
    "Stop": [
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "bash ~/.claude/hooks/session-end.sh"
          }
        ]
      }
    ]
  }
}
SETTINGS

# ── VERIFY ─────────────────────────────────────────────────
echo "Step 5/6 — Verifying installation..."

SKILL_COUNT=$(ls "$CLAUDE_DIR/skills/" | wc -l | xargs)
AGENT_COUNT=$(ls "$CLAUDE_DIR/agents/" | wc -l | xargs)
CMD_COUNT=$(ls "$CLAUDE_DIR/commands/" | wc -l | xargs)
HOOK_COUNT=$(ls "$CLAUDE_DIR/hooks/" | wc -l | xargs)

echo "  Skills:   $SKILL_COUNT / 8 expected"
echo "  Agents:   $AGENT_COUNT / 6 expected"
echo "  Commands: $CMD_COUNT / 10 expected"
echo "  Hooks:    $HOOK_COUNT / 3 expected"

if [ "$SKILL_COUNT" -ne 8 ] || [ "$AGENT_COUNT" -ne 6 ] || \
   [ "$CMD_COUNT" -ne 10 ] || [ "$HOOK_COUNT" -ne 3 ]; then
  echo "⚠️  Count mismatch — check the files above"
else
  echo "  ✅ All counts correct"
fi

# ── DONE ───────────────────────────────────────────────────
echo ""
echo "Step 6/6 — Done."
echo ""
echo "╔══════════════════════════════════════════════════════╗"
echo "║              Installation Complete ✅                 ║"
echo "╠══════════════════════════════════════════════════════╣"
echo "║  Next: copy project-template/ files to each project  ║"
echo "║  Then open Claude Code and run: /plan                 ║"
echo "╚══════════════════════════════════════════════════════╝"
echo ""
echo "Project template files are in: $SCRIPT_DIR/project-template/"
echo "Copy to your project root:     cp project-template/* <your-project>/"
echo ""
