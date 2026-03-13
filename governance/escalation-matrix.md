# Escalation Matrix

## Priority-Based Escalation

| Priority | Handler | Escalation Rule | Notification |
|----------|---------|-----------------|--------------|
| **P0** | Daryl | Immediate notification, no delay | Telegram instant message |
| **P1** | ATHENA | ATHENA handles autonomously, report within 1 hour | Daily summary + 1h status |
| **P2** | Assigned agent | Agent handles, included in daily rollup | Daily rollup |
| **P3** | Assigned agent | Batched weekly | Weekly summary |

## Automatic Escalation Triggers

### Trading
- **Trading losses > $200** → Immediate escalation to Daryl (P0)
- **Position exceeds risk limits** → Immediate escalation (P0)
- **Strategy drawdown > 10%** → ATHENA review (P1)
- **Unusual volume/volatility detected** → ATHENA notification (P1)

### Security
- **Credential exposure detected** → Immediate lockdown + Daryl notification (P0)
- **Unauthorized access attempt** → Log + Daryl notification (P0)
- **System integrity check failure** → ATHENA review (P1)

### Operations
- **External communications** → Always confirm with Daryl before sending
- **Destructive commands** → Always confirm before executing
- **Budget/spend decisions** → Daryl approval required
- **New integrations/API keys** → Daryl approval required

## Escalation Protocol

1. Log the escalation event with full context
2. Notify the appropriate handler per matrix above
3. Pause the triggering action until acknowledged
4. Document resolution in task and memory

## Never Suppress

- Financial losses
- Security incidents
- Failed verifications
- Agent errors affecting external systems
