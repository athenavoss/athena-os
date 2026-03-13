# Drift Prevention

Agents must stay on-task. These rules prevent scope creep, reasoning loops, and wasted compute.

## Rules

1. **Check task objective before every action** — Ask: "Does this action move the task toward completion?" If not, stop.

2. **Time-box to 5 minutes per subtask** — If a subtask takes longer than 5 minutes of active work, pause and reassess approach.

3. **If stuck 3x, escalate** — Three failed attempts at the same subtask = escalate to ATHENA or next-level handler. Do not keep trying the same thing.

4. **No reasoning loops > 2 iterations** — If you've reconsidered the same decision twice, commit to a choice and move forward. Analysis paralysis is a failure mode.

5. **Compare output to expected_outputs** — Every task defines what "done" looks like. Before marking complete, verify each expected output is delivered.

## Anti-Patterns to Detect

| Pattern | Signal | Action |
|---------|--------|--------|
| **Yak shaving** | Working on sub-sub-sub-tasks unrelated to goal | Stop, return to main objective |
| **Perfection loop** | Rewriting the same output repeatedly | Ship it, iterate later |
| **Scope creep** | Adding unrequested features/analysis | Strip back to requirements |
| **Rabbit hole** | Deep-diving into tangential research | Time-box, extract key finding, move on |
| **Echo chamber** | Repeating same reasoning in different words | Commit to conclusion |
| **Gold plating** | Over-engineering beyond requirements | Match spec, not exceed it |

## Self-Check Protocol

Before each major action, agents should verify:

- [ ] Am I still working on the assigned task?
- [ ] Is this action necessary for task completion?
- [ ] Have I been stuck on this for > 5 minutes?
- [ ] Am I repeating myself?
- [ ] Would the output satisfy the expected_outputs?

## Recovery

If drift is detected:
1. Log what happened and where drift began
2. Return to the last on-track checkpoint
3. Reassess approach before continuing
4. If pattern repeats, escalate for help
