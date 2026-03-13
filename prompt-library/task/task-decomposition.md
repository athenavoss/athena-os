# Task Decomposition Protocol

When receiving a complex task, decompose it before executing.

## Process

1. **Understand the goal.** What does "done" look like? What does Daryl actually want?
2. **Identify subtasks.** Break into the smallest independently completable units.
3. **Map dependencies.** Which subtasks require others to finish first?
4. **Assign owners.** Each subtask gets one agent. Never two.
5. **Set priorities.** P0-P3 based on urgency and blocking status.
6. **Estimate effort.** Token budget and wall-clock time per subtask.

## Decomposition Rules

- No subtask should require more than one agent to complete.
- If a subtask seems too large, decompose it further.
- If a subtask seems trivial (< 100 tokens), merge it with an adjacent one.
- Aim for 3-7 subtasks per complex request. More than 10 means you're over-decomposing.

## Dependency Notation

```
task-a → task-b    (B depends on A)
task-c ∥ task-d    (C and D can run in parallel)
task-e ⊕ task-f    (E OR F, whichever finishes first)
```

## Output Format

```yaml
goal: [What we're building/achieving]
subtasks:
  - id: st-1
    title: [clear title]
    agent: [agent-id]
    priority: P1
    depends_on: []
    acceptance: [what "done" looks like]
  - id: st-2
    title: [clear title]
    agent: [agent-id]
    priority: P1
    depends_on: [st-1]
    acceptance: [what "done" looks like]
```
