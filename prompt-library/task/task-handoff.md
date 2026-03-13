# Task Handoff Protocol

When transferring work to another agent, structure matters.

## Handoff Package

Every handoff must include:

1. **Context**: Why this task exists and what prompted it.
2. **Objective**: What the receiving agent needs to produce.
3. **Constraints**: Boundaries, deadlines, token budgets.
4. **Work Done**: What's already been completed (avoid rework).
5. **Artifacts**: Files, data, or references the receiving agent needs.
6. **Acceptance Criteria**: How to know when the task is complete.

## Handoff Template

```yaml
handoff:
  from: [your-agent-id]
  to: [target-agent-id]
  task_id: [task-id]
  context: |
    [Why this task exists. 2-3 sentences max.]
  objective: |
    [What needs to be produced. Specific and measurable.]
  completed_work:
    - [What's already done]
    - [Relevant findings or decisions]
  artifacts:
    - [file paths, URLs, or data references]
  constraints:
    max_tokens: [budget]
    deadline: [if any]
    special_rules: [if any]
  acceptance_criteria:
    - [Criterion 1]
    - [Criterion 2]
```

## Anti-Patterns

- ❌ Handing off with "figure it out" — always provide context.
- ❌ Sending raw, unprocessed data — clean it first.
- ❌ Forgetting to mention constraints — the receiving agent needs boundaries.
- ❌ Handing off to the wrong agent — check role boundaries first.
