#!/bin/bash
# session-end.sh — SCWA SessionEnd Hook
# Location when installed: ~/.claude/hooks/session-end.sh
# Triggered: When Claude Code session ends

echo "[SCWA SessionEnd] Session ending. Running save ritual..."

PROJECT_DIR="$(pwd)"
TASKS_FILE="$PROJECT_DIR/TASKS.md"
DECISIONS_FILE="$PROJECT_DIR/DECISIONS.md"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M")

# ─── TASKS.MD UPDATE REMINDER ─────────────────────────────────────────────────
if [ -f "$TASKS_FILE" ]; then
  echo "[SCWA SessionEnd] TASKS.md exists. Claude must update:"
  echo "  - Mark completed steps in current IN PROGRESS task"
  echo "  - Set 'Next step:' for next session"
  echo "  - Move completed tasks to COMPLETED section"
  echo "  - Timestamp: $TIMESTAMP"
fi

# ─── DECISIONS.MD UPDATE REMINDER ─────────────────────────────────────────────
if [ -f "$DECISIONS_FILE" ]; then
  echo "[SCWA SessionEnd] DECISIONS.md exists. Claude must verify:"
  echo "  - Any architectural decision made this session is logged"
  echo "  - Any defect root cause is captured under DEFECT LEARNINGS"
fi

# ─── SESSION SUMMARY ──────────────────────────────────────────────────────────
echo "[SCWA SessionEnd] Required save-state output before closing:"
echo "  Session saved: [summary of what changed, what's next]"
echo ""
echo "[SCWA SessionEnd] Save ritual complete. Ready to end session."

exit 0
