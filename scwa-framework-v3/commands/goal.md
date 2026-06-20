---
name: goal
description: Autonomous goal execution loop. Invoked with /goal [objective]. Sets
  a high-level objective and runs autonomously through plan → spec → chunk → build
  → verify cycles until the goal is complete or a human decision point is reached.
  Use for well-defined goals that span multiple tasks. Stops immediately on ambiguity,
  out-of-scope discovery, or any P0 risk signal.
---

# /goal Command

Autonomous execution loop. Set a goal. Claude runs until done or blocked.

## Usage

```
/goal Implement garnishment cap calculation for all active states
/goal Add mid-period hire proration for salaried employees end-to-end
/goal Set up QA-REPORT.md generation for the pay run flow
```

## Autonomous Loop

```
GOAL SET → PLAN → SPEC → CHUNK → BUILD → VERIFY → NEXT CHUNK
              ↑___________________________|
              Loop until all chunks complete or STOP condition hit
```

For each chunk in the loop:
1. /plan — restore context, confirm we're on track
2. /spec — spec the chunk (if not already specced)
3. Build — implement with tdd-enforcer active
4. /verify — confirm acceptance criteria met
5. → Next chunk, or STOP if complete

## Hard Stop Conditions

Claude STOPS the autonomous loop and waits for human input when:

- **Ambiguity:** a required decision has two valid options — not Claude's call
- **Out-of-scope discovery:** a necessary change is outside declared scope
- **P0 risk:** any signal of incorrect monetary calculation, data corruption, security issue
- **Test failure that can't be explained:** systematic-debug Phase 2 has >1 equal-probability hypothesis
- **Missing spec approval:** a new chunk needs spec the user hasn't approved

## Stop Output Format

```
🛑 GOAL LOOP STOPPED — Human decision required

Goal: [original goal]
Progress: [X of N chunks complete]
Stop reason: [specific reason — ambiguity / scope / P0 / etc.]
Decision needed: [exact question that needs answering]
Options: [2–3 concrete options if applicable]

Resume with: /goal resume [your decision]
```

## Token Efficiency Note

/goal is for well-defined, bounded goals only.
Open-ended goals ("improve the codebase") will trigger an immediate stop
requesting a scoped objective. This command is Sonnet-tuned — it works
best when the goal can be chunked into <5 independently completable tasks.
