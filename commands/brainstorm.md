---
name: brainstorm
description: Structured ideation session. Invoked with /brainstorm.
  Under 60 lines of activation. Auto-selects 2 ideation techniques.
  Outputs ideas to TASKS.md format, insights to DECISIONS.md.
  Derived from BMAD Method workflow.
---

# /brainstorm Command

Structured ideation. Direct output. No pre-flight theater.

## Activation

```
/brainstorm [topic or problem statement]
```

## What Happens

1. Auto-select 2 ideation techniques best suited to the problem type:
   - Constraint removal ("what if this limit didn't exist?")
   - Analogy transfer ("how does [other domain] solve this?")
   - Inversion ("what would make this maximally worse?")
   - First principles ("what is the smallest true thing we know?")
   - 10x thinking ("what would 10x the impact look like?")

2. Generate ideas — minimum 10, organized by category

3. Extract insights — what patterns emerge across the ideas?

## Output Format

**Ideas** → formatted as TASKS.md backlog entries (ready to spec and queue)
**Insights** → formatted as DECISIONS.md entries (context for future decisions)

## Constraints (Sonnet/token-efficient)

- No lengthy preamble — start generating immediately
- No meta-commentary on the technique being used — just use it
- No "here are some ideas to consider" — just the ideas, titled and actionable
- Under 800 tokens total output unless complexity demands more
