---
name: update
description: Manual session save command. Invoked with /update. Triggers the session
  save ritual explicitly — updates TASKS.md with progress, logs decisions to DECISIONS.md,
  and produces a save-state summary. Use at end of session or after completing a chunk.
  Part of the 5-phase protocol: /plan → /spec → /chunk → /verify → /update.
---

# /update Command

Manual session save. Run at the end of every session or after completing a chunk.


## Self-Healing State Verification
Before proceeding with the update, you MUST verify the structural integrity of `TASKS.md`:
1. Use file tools to check the format.
2. Ensure the anchor `Files in scope:` is present.
3. Ensure the anchor `## IN PROGRESS` is present.
4. If either is missing or malformed, you MUST restore the structural anchors using edit tools before saving the session. This prevents context amnesia in future sessions.

## What It Does

1. **TASKS.md update:**
   - Mark steps completed in the current IN PROGRESS task
   - Set "Next step:" field for the next session (specific, actionable)
   - Move fully completed tasks to COMPLETED section with date and outcome
   - Add any new tasks discovered during this session to BACKLOG

2. **DECISIONS.md update:**
   - Log any architectural decision made this session
   - Log any defect root cause under DEFECT LEARNINGS
   - Include "Prevented By" for all defects — no exceptions

3. **Session summary output:**
```
Session saved — [Date]
Completed: [what was finished]
In progress: TASK-[XXX] — [next step set]
Decisions logged: [count] — [brief description]
New backlog items: [count]
Next session starts at: [exact, specific action]
```

## 5-Phase Protocol Position

```
/plan → /spec → /chunk → /verify → /update
                                       ↑
                               Close session here
```

## When to Run

- End of every session (mandatory)
- After completing any chunk
- After any architectural decision
- Before switching to a different task

## Never Skip This

The 90-second save ritual is what gives Claude Code persistent memory.
Skipping /update means next session starts cold.
Cold start = re-explaining context = wasted tokens = wasted time.
