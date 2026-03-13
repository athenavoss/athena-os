# Tasks

Task management system for ATHENA OS. Every unit of work flows through this lifecycle.

## Task Lifecycle

```
pending → triaged → active → review → completed
                      ↓        ↓
                   blocked    failed
                      ↓        ↓
                   active   archived
```

### States

| State | Description | Owner |
|-------|-------------|-------|
| `pending` | New task, not yet evaluated | Unassigned |
| `triaged` | Evaluated, prioritized, assigned | ATHENA |
| `active` | Currently being worked | Assigned agent |
| `review` | Work complete, awaiting verification | ATHENA |
| `blocked` | Cannot proceed, blocker documented | Assigned agent |
| `completed` | Verified and closed | ATHENA |
| `failed` | Could not be completed, reason documented | ATHENA |
| `archived` | Historical record, no longer active | System |

## Priority Levels

- **P0** — Critical. Immediate action. Daryl notified instantly.
- **P1** — High. ATHENA handles, report within 1 hour.
- **P2** — Medium. Assigned agent handles, daily rollup.
- **P3** — Low. Batched weekly.

## Task Structure

Every task follows the schema defined in `/schemas/task-schema.json`. Required fields:

- `id` — Unique identifier (TASK-XXXX)
- `title` — Clear, actionable description
- `status` — Current lifecycle state
- `priority` — P0–P3
- `assigned_to` — Agent or human responsible
- `created_at` — ISO 8601 timestamp
- `description` — What needs to happen
- `expected_outputs` — How we know it's done

## Files

- `queue.json` — Active task queue
- `templates/` — Task templates by type (trading-scan, research, build)

## Rules

1. Every task has exactly one owner at any time
2. Blocked tasks must document the blocker and who can unblock
3. Failed tasks must document why and lessons learned
4. Tasks older than 30 days without activity get flagged for review
5. P0 tasks cannot be deprioritized without Daryl's approval
