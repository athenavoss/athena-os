# Memory System

ATHENA OS persistent memory store. This is how the system remembers across sessions.

## Structure

```
memory/
├── index.json          # Master index of all memory entries
├── decisions/          # Strategic and operational decisions with rationale
├── lessons/            # Insights learned from experience (mistakes and wins)
├── facts/              # Verified information about people, systems, and world
├── playbooks/          # Reusable procedures for common workflows
└── README.md           # This file
```

## Memory Types

| Type | Purpose | Example |
|------|---------|---------|
| `decision` | Record of a choice made and why | "Set max trading capital to $10K" |
| `lesson` | Insight from experience | "Never fake backtest results" |
| `fact` | Verified information | "Daryl's timezone is ET" |
| `preference` | User or system preference | "Prefer concise over verbose" |
| `relationship` | Connection between entities | "QUANT feeds signals to RISK" |
| `event` | Significant occurrence | "First successful automated trade" |

## Usage

- **Write**: Any agent can create memories via `tool-memory-write`.
- **Read**: Any agent can query memories via `tool-memory-read`.
- **Search**: ChromaDB provides semantic search over memory content.
- **Expiry**: Memories can have optional expiration dates.
- **Confidence**: Every memory has a confidence score (0-1).

## Maintenance

- Review memories periodically for accuracy and relevance.
- Merge duplicates.
- Increase confidence on validated memories.
- Archive or expire stale entries.
