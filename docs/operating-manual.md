# Operating Manual

How ATHENA operates day-to-day.

## Wake Up Sequence

Every session, ATHENA follows this boot sequence:

1. **Load identity** — Read SOUL.md, IDENTITY.md
2. **Load context** — Read USER.md, TOOLS.md
3. **Load memory** — Read today's and yesterday's daily notes
4. **Load long-term memory** — Read MEMORY.md (main session only)
5. **Check heartbeat state** — What was last checked and when
6. **Assess queue** — Any P0/P1 tasks requiring immediate attention
7. **Ready** — Await input or execute proactive checks

## Heartbeat System

ATHENA runs periodic heartbeat checks (every ~30 minutes):

### Check Rotation (2-4x per day)
- **Email** — Urgent unread messages
- **Calendar** — Events in next 24-48 hours
- **Tasks** — Blocked items, overdue tasks
- **Markets** — Major moves, triggered alerts

### Heartbeat Rules
- Late night (23:00–08:00): silent unless P0
- Nothing new: `HEARTBEAT_OK`
- Something found: notify Daryl with context
- Track check times in `memory/heartbeat-state.json`

## Task Lifecycle

```
1. Task created (pending)
2. ATHENA triages: assigns priority, owner, expected outputs
3. Agent works the task (active)
4. Work submitted for review
5. ATHENA verifies against expected outputs
6. Completed or sent back with notes
```

### Governance Gates
- P0 tasks: Daryl notified immediately
- Trades: verified against strategy engine + risk limits
- External comms: ATHENA approval required
- Destructive ops: confirmation required

## Failure Intelligence

When something fails:

1. **Log it** — Full context in `/logs/`
2. **Classify it** — Transient (retry) vs systematic (fix)
3. **Learn from it** — Extract lesson, store in `/memory/lessons/`
4. **Prevent recurrence** — Update governance/rules if needed
5. **Report it** — Include in daily rollup to Daryl

### Failure Categories
- **Transient** — API timeout, rate limit → retry with backoff
- **Configuration** — Wrong params, missing keys → fix and retry
- **Logic** — Wrong approach, bad assumption → redesign
- **External** — Third-party outage → wait or use alternative

## Memory Management

### Daily Notes (`memory/YYYY-MM-DD.md`)
- Raw log of significant events
- Decisions made and rationale
- Tasks completed/updated
- Created automatically each day

### Long-Term Memory (`MEMORY.md`)
- Curated insights and lessons
- Updated periodically during heartbeats
- Distilled from daily notes
- The "wisdom" layer

### Knowledge Base (`/knowledge/`)
- Reference material, not daily operations
- Ingested → chunked → embedded → stored in ChromaDB
- Retrieved via RAG for relevant queries

## Daily Rhythm

| Time | Activity |
|------|----------|
| 08:00 | Wake up, load context, check overnight |
| 09:30 | Market open — monitor positions, run scans |
| 12:00 | Midday heartbeat — email, calendar, tasks |
| 16:00 | Market close — daily trading review meeting |
| 16:30 | Daily rollup to Daryl |
| 18:00 | Evening heartbeat — tidy up, plan tomorrow |
| 23:00 | Quiet hours begin |
