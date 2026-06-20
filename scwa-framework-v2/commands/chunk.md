---
name: chunk
description: Task decomposition command. Invoked with /chunk.
  Breaks a large task into safe, independently completable sub-tasks.
  Each chunk is a TASKS.md entry with its own scope declaration.
  Prevents session bloat and context overflow on large features.
---

# /chunk Command

Break large work into safe sub-tasks. Prevent context overflow.

## Usage

```
/chunk [large task description or TASK-XXX reference]
```

## When to Use

- Any task estimated "Large" (>8 hours)
- Any task touching more than 5 files
- Any task spanning multiple SDLC phases (spec + build + test + review)
- Any task where you're not sure where to start

## Chunking Protocol

1. **Identify the seams** — where can this work be cleanly split?
   Good seams: layer boundaries (DB / API / UI), feature toggles,
   independent sub-features, test-first checkpoints

2. **Sequence the chunks** — which must complete before the next begins?
   Draw the dependency chain explicitly.

3. **Size each chunk** — each chunk should be completable in one session (<2 hours)
   If a chunk is still "Medium" after splitting, split it again.

4. **Scope each chunk** — each chunk gets its own Files In Scope / Out of Scope
   No chunk should have scope ambiguity.

## Output Format

```
## Chunks for: [Original task]

### CHUNK-001: [Name]
Prerequisite: None
Files in scope: [list]
Deliverable: [what exists when this chunk is done]
Estimated time: [<1h / 1h / 2h]

### CHUNK-002: [Name]
Prerequisite: CHUNK-001 complete
Files in scope: [list]
Deliverable: [what exists when this chunk is done]
Estimated time: [<1h / 1h / 2h]
```

Adds all chunks to TASKS.md as separate queued tasks.
