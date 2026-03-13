# Task Completion Protocol

A task isn't done until it's properly closed.

## Completion Checklist

- [ ] All acceptance criteria met.
- [ ] Output delivered in the correct format.
- [ ] Artifacts are accessible and referenced.
- [ ] Errors and exceptions handled or documented.
- [ ] Token usage logged.
- [ ] Memory updated with relevant learnings.
- [ ] Task status updated to `completed` or `failed`.

## Completion Report

Every completed task generates:

```yaml
completion:
  task_id: [id]
  status: completed
  summary: |
    [What was accomplished in 1-3 sentences.]
  artifacts:
    - [List of deliverables with paths/references]
  metrics:
    tokens_used: [count]
    duration_ms: [wall clock time]
    retries: [count]
  lessons:
    - [What was learned, if anything]
  follow_up:
    - [Suggested next steps, if any]
```

## Failure Report

When a task fails:

```yaml
failure:
  task_id: [id]
  status: failed
  reason: |
    [Why the task failed. Be specific.]
  attempted:
    - [What approaches were tried]
  blockers:
    - [What prevented completion]
  recommendation: |
    [How to proceed — retry, reassign, escalate, or abandon]
```

## Post-Completion

- Close the loop with the requesting agent or Daryl.
- Update memory if new knowledge was gained.
- Log metrics for performance tracking.
- Don't move to the next task until this one is properly closed.
