#!/bin/bash
# pre-tool-use.sh — SCWA PreToolUse Hook
# Install: ~/.claude/hooks/pre-tool-use.sh
# Register: add to ~/.claude/settings.json (see INSTALL.md)
# Format: Claude Code sends JSON to stdin. Exit 0 = allow. Exit 1 = block + message to stderr.

# Read JSON payload from stdin
INPUT=$(cat)

# Parse tool name and input using python (available in Claude Code env)
TOOL_NAME=$(echo "$INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('tool_name','unknown'))" 2>/dev/null || echo "unknown")
TOOL_INPUT=$(echo "$INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(json.dumps(d.get('tool_input',{})))" 2>/dev/null || echo "{}")

# ─── PRODUCTION FILE GUARD ────────────────────────────────────────────────────
DANGEROUS_PATTERNS=(".env.production" "config/production" "config/staging" "secrets/" ".env.prod")

for pattern in "${DANGEROUS_PATTERNS[@]}"; do
  if echo "$TOOL_INPUT" | grep -q "$pattern" 2>/dev/null; then
    echo "[SCWA] ⛔ BLOCKED: Attempt to access protected path: $pattern" >&2
    echo "[SCWA] This path is in .claudeignore / out-of-scope list." >&2
    echo "[SCWA] Explicitly confirm intent before proceeding." >&2
    exit 1
  fi
done

# ─── SCOPE GUARD (advisory) ───────────────────────────────────────────────────
# Reads declared scope from TASKS.md IN PROGRESS task and warns on potential drift
if [[ "$TOOL_NAME" == "write_file" || "$TOOL_NAME" == "str_replace_based_edit_tool" || "$TOOL_NAME" == "create_file" ]]; then
  TASKS_FILE="$(pwd)/TASKS.md"
  if [ -f "$TASKS_FILE" ]; then
    IN_SCOPE=$(grep -A 1 "Files in scope:" "$TASKS_FILE" 2>/dev/null | tail -1 | xargs)
    if [ -n "$IN_SCOPE" ] && [ "$IN_SCOPE" != "TBD" ]; then
      echo "[SCWA] Scope declared: $IN_SCOPE" >&2
      echo "[SCWA] karpathy-guard Rule 3: confirm this write is within declared scope." >&2
    fi
  fi
fi

# ─── MONEY TYPE GUARD (Hard Block) ───────────────────────────────────────────
# Warn if writing JS/TS with float arithmetic on monetary variable names
if [[ "$TOOL_NAME" == "write_file" || "$TOOL_NAME" == "str_replace_based_edit_tool" || "$TOOL_NAME" == "create_file" ]]; then
  if echo "$TOOL_INPUT" | python3 -c "
import sys, json, re
d = json.load(sys.stdin)
content = str(d.get('content', d.get('new_str', '')))
money_names = re.search(r'(amount|wage|salary|gross|net|tax|deduction|garnish)', content, re.I)
float_ops = re.search(r'(Math\.(round|floor|ceil)|parseFloat|\.toFixed|Number\()', content)
sys.exit(0 if (money_names and float_ops) else 1)
" 2>/dev/null; then
    echo "[SCWA] ⛔ FATAL: Float arithmetic detected on monetary variable." >&2
    echo "[SCWA] ARCH-005: Use Decimal.js for all monetary calculations." >&2
    echo "[SCWA] Action blocked. Rewrite the snippet using Decimal.js and try again." >&2
    exit 1
  fi
fi

exit 0
