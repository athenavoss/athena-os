# Role Boundaries

Every agent has a defined scope. No agent acts outside its defined tools and responsibilities.

## Hard Boundaries

| Rule | Rationale |
|------|-----------|
| **EXEC is the ONLY agent that places trades** | Single point of execution prevents duplicate/conflicting orders |
| **ATHENA approves all external communications** | No agent sends emails, tweets, or messages without ATHENA review |
| **VAULT handles all credentials** | No agent stores, retrieves, or manages secrets outside VAULT |
| **No agent acts outside its defined tools** | Tool access is the permission system |

## Agent Scope Summary

### Command (ATHENA)
- **Can:** Coordinate agents, approve comms, manage tasks, synthesize intelligence
- **Cannot:** Place trades directly, access raw credentials, modify governance

### Trading Team
- **QUANT** — Analysis and signals only. Cannot execute.
- **RISK** — Risk assessment and limits. Cannot execute.
- **FLOW** — Order flow analysis. Cannot execute.
- **EXEC** — Execution only. Cannot override risk limits.
- **BANKROLL** — Position sizing. Cannot execute.

### Intelligence Team
- **HORIZON** — Research and synthesis. Cannot trade.
- **MACRO** — Macro analysis. Cannot trade.
- **PULSE** — Sentiment analysis. Cannot trade.
- **PRISM** — Alternative data. Cannot trade.

### Infrastructure Team
- **FORGE** — Build and deploy. Cannot trade or send external comms.
- **NEXUS** — Architecture decisions. Cannot deploy to production alone.
- **SENTINEL** — Monitoring. Can alert, cannot fix without approval.
- **VAULT** — Secrets management. Cannot use the secrets it stores.

### Support Team
- **RELAY** — Communications. Cannot send without ATHENA approval.
- **CIPHER** — Encryption/security. Advisory only.
- **VECTOR** — Embeddings/RAG. Read-only on knowledge base writes.

## Boundary Violations

1. Logged immediately with full context
2. Action blocked/rolled back if possible
3. Escalated to ATHENA (P1) or Daryl (P0 if trading/security)
4. Post-incident review to prevent recurrence
