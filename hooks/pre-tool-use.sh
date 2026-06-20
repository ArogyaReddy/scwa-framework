#!/bin/bash
# pre-tool-use.sh — SCWA PreToolUse Hook
# Location when installed: ~/.claude/hooks/pre-tool-use.sh
# Triggered: Before Claude executes any tool call

# Read tool name and target from Claude Code hook env vars
TOOL_NAME="${CLAUDE_TOOL_NAME:-unknown}"
TOOL_INPUT="${CLAUDE_TOOL_INPUT:-}"

# ─── SCOPE GUARD ──────────────────────────────────────────────────────────────
# Reads declared scope from TASKS.md current task "Files in scope" field.
# Warns if Claude is about to write to a file not in declared scope.

TASKS_FILE="$(pwd)/TASKS.md"
if [ -f "$TASKS_FILE" ] && [[ "$TOOL_NAME" == *"write"* || "$TOOL_NAME" == *"edit"* || "$TOOL_NAME" == *"create"* ]]; then
  # Extract in-scope files from current IN PROGRESS task
  IN_SCOPE=$(grep -A 2 "Files in scope:" "$TASKS_FILE" 2>/dev/null | head -5)
  if [ -n "$IN_SCOPE" ]; then
    echo "[SCWA PreToolUse] Tool: $TOOL_NAME"
    echo "[SCWA PreToolUse] Declared scope: $IN_SCOPE"
    echo "[SCWA PreToolUse] Verify this write is within declared scope before proceeding."
  fi
fi

# ─── PRODUCTION GUARD ─────────────────────────────────────────────────────────
# Block writes to known production/sensitive files

DANGEROUS_PATTERNS=(
  ".env.production"
  "config/production"
  "config/staging"
  "database/migrations/applied"
  "secrets/"
)

for pattern in "${DANGEROUS_PATTERNS[@]}"; do
  if echo "$TOOL_INPUT" | grep -q "$pattern" 2>/dev/null; then
    echo "[SCWA PreToolUse] ⚠️  BLOCKED: Attempt to access sensitive path: $pattern"
    echo "[SCWA PreToolUse] This path is marked out-of-scope in .claudeignore."
    echo "[SCWA PreToolUse] If this is intentional, explicitly confirm before proceeding."
    exit 1
  fi
done

# ─── MONEY TYPE GUARD ─────────────────────────────────────────────────────────
# Warn if writing JS/TS that uses Math operations on likely monetary variables

if [[ "$TOOL_NAME" == *"write"* ]] && echo "$TOOL_INPUT" | grep -qE "(amount|wage|salary|gross|net|tax|deduction|garnish)" 2>/dev/null; then
  if echo "$TOOL_INPUT" | grep -qE "Math\.(round|floor|ceil)|parseFloat|toFixed" 2>/dev/null; then
    echo "[SCWA PreToolUse] ⚠️  WARNING: Detected float arithmetic on monetary variable."
    echo "[SCWA PreToolUse] Use Decimal.js for all monetary calculations. See ARCH-005 in DECISIONS.md."
  fi
fi

exit 0
