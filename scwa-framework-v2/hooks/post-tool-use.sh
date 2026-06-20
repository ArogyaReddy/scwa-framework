#!/bin/bash
# post-tool-use.sh — SCWA PostToolUse Hook
# Install: ~/.claude/hooks/post-tool-use.sh
# Register: add to ~/.claude/settings.json (see INSTALL.md)
# Triggered: After Claude executes any tool call

INPUT=$(cat)

TOOL_NAME=$(echo "$INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('tool_name','unknown'))" 2>/dev/null || echo "unknown")
TOOL_OUTPUT=$(echo "$INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(str(d.get('tool_output',''))[:500])" 2>/dev/null || echo "")
EXIT_CODE=$(echo "$INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('exit_code',0))" 2>/dev/null || echo "0")

# ─── TEST GATE REMINDER ───────────────────────────────────────────────────────
# After writing to src/ service/repo/api layer, remind about TDD gate
if [[ "$TOOL_NAME" == "write_file" || "$TOOL_NAME" == "str_replace_based_edit_tool" ]]; then
  if echo "$TOOL_OUTPUT" | grep -qE "src/(services|api|repositories|models|payroll)" 2>/dev/null; then
    echo "[SCWA] Production file modified." >&2
    echo "[SCWA] tdd-enforcer gate: failing test must have existed before this write." >&2
  fi
fi

# ─── DECISION CAPTURE REMINDER ────────────────────────────────────────────────
if echo "$TOOL_OUTPUT" | grep -qiE "(migration|schema|architect|decision|tradeoff|pattern)" 2>/dev/null; then
  echo "[SCWA] Architecture signal detected. Log decision to DECISIONS.md before session end." >&2
fi

# ─── FAILED COMMAND ALERT ─────────────────────────────────────────────────────
if [ "$EXIT_CODE" != "0" ] && [ "$EXIT_CODE" != "" ]; then
  echo "[SCWA] ⚠️  Tool exited with code $EXIT_CODE" >&2
  echo "[SCWA] systematic-debug protocol: complete Phase 1 (Intake) before proposing any fix." >&2
fi

exit 0
