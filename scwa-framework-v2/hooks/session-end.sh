#!/bin/bash
# session-end.sh — SCWA SessionEnd Hook
# Install: ~/.claude/hooks/session-end.sh
# Register: add to ~/.claude/settings.json (see INSTALL.md)
# Triggered: When Claude Code session ends

INPUT=$(cat)
TIMESTAMP=$(date "+%Y-%m-%d %H:%M")
PROJECT_DIR="$(pwd)"

echo "[SCWA SessionEnd] $TIMESTAMP — Running save ritual..." >&2

# Check TASKS.md exists and remind
if [ -f "$PROJECT_DIR/TASKS.md" ]; then
  echo "[SCWA SessionEnd] TASKS.md found. Required updates:" >&2
  echo "  1. Mark completed steps in current IN PROGRESS task" >&2
  echo "  2. Set 'Next step:' clearly for next session" >&2
  echo "  3. Move finished tasks to COMPLETED section" >&2
fi

# Check DECISIONS.md
if [ -f "$PROJECT_DIR/DECISIONS.md" ]; then
  echo "[SCWA SessionEnd] DECISIONS.md found. Verify:" >&2
  echo "  1. Any architectural decision made this session is logged" >&2
  echo "  2. Any defect root cause captured under DEFECT LEARNINGS" >&2
fi

echo "[SCWA SessionEnd] Required final output: 'Session saved. [summary]. Next: [step].'" >&2
exit 0
