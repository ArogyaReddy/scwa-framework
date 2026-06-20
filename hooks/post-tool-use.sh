#!/bin/bash
# post-tool-use.sh — SCWA PostToolUse Hook
# Location when installed: ~/.claude/hooks/post-tool-use.sh
# Triggered: After Claude executes any tool call

TOOL_NAME="${CLAUDE_TOOL_NAME:-unknown}"
TOOL_OUTPUT="${CLAUDE_TOOL_OUTPUT:-}"
TOOL_EXIT="${CLAUDE_TOOL_EXIT:-0}"

# ─── TEST GATE ────────────────────────────────────────────────────────────────
# After any write to src/ files, remind Claude to verify test coverage

if [[ "$TOOL_NAME" == *"write"* ]] || [[ "$TOOL_NAME" == *"edit"* ]]; then
  if echo "$TOOL_OUTPUT" | grep -qE "src/(services|api|repositories|models)" 2>/dev/null; then
    echo "[SCWA PostToolUse] Production file modified. TDD gate: ensure failing test existed before this write."
    echo "[SCWA PostToolUse] If no test covers this change, tdd-enforcer skill requires one now."
  fi
fi

# ─── DECISION CAPTURE ─────────────────────────────────────────────────────────
# After architecture-affecting changes, remind to log decision

if [[ "$TOOL_NAME" == *"write"* ]]; then
  if echo "$TOOL_OUTPUT" | grep -qiE "(migration|schema|architecture|decision|tradeoff)" 2>/dev/null; then
    echo "[SCWA PostToolUse] Potential architectural change detected."
    echo "[SCWA PostToolUse] If a design decision was made, log it in DECISIONS.md before session end."
  fi
fi

# ─── FAILED COMMAND ALERT ─────────────────────────────────────────────────────
if [ "$TOOL_EXIT" != "0" ]; then
  echo "[SCWA PostToolUse] ⚠️  Tool exited with code $TOOL_EXIT"
  echo "[SCWA PostToolUse] Triggering systematic-debug skill protocol."
  echo "[SCWA PostToolUse] Do not attempt a fix before completing Phase 1 (Intake & Reproduction)."
fi

exit 0
