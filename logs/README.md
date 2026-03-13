# Logs

Structured logging for all ATHENA OS operations.

## What to Log

| Event Type | Template | Retention |
|------------|----------|-----------|
| Tool calls | `templates/tool-call.json` | 30 days |
| Task outcomes | `templates/task-outcome.json` | 30 days |
| Errors | `templates/error.json` | 30 days |
| Token usage | `templates/token-usage.json` | 30 days |
| Lessons learned | Stored in `/memory/lessons/` | Permanent |

## Log Levels

- **ERROR** — Something failed. Needs attention.
- **WARN** — Unexpected but handled. Monitor for patterns.
- **INFO** — Normal operations. Audit trail.
- **DEBUG** — Verbose. Only enable for troubleshooting.

## Retention Policy

- **Raw logs:** 30 days, then archived or deleted
- **Lessons learned:** Permanent — stored in `/memory/lessons/`
- **Aggregated metrics:** Permanent (daily/weekly rollups)

## Rules

1. Every tool call is logged with input, output, latency, and cost
2. Every task state transition is logged
3. Every error includes full context for reproduction
4. Token usage is tracked per agent, per task, per day
5. Logs never contain raw credentials or secrets
6. Log schema must match templates in `templates/`

## Querying

Logs are stored as JSON files organized by date: `YYYY-MM-DD/`. Use `sqlite_query` for aggregated analysis or `jq` for raw file queries.
