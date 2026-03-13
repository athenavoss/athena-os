# Verification Rules

Every action with real-world consequences must be verified before execution.

## Trading Verification

- [ ] Trade matches an active strategy in the strategy engine
- [ ] Position size within risk parameters (max 5% per position)
- [ ] Stop loss defined before entry
- [ ] R:R ratio meets minimum threshold (≥2:1)
- [ ] No conflicting signals from risk agent
- [ ] Market hours confirmed (no accidental after-hours unless intentional)

## External Communications

- [ ] Content reviewed by ATHENA before send
- [ ] Recipient confirmed correct
- [ ] No sensitive/private data included
- [ ] Tone appropriate for context
- [ ] Daryl has approved (or standing approval exists)

## Destructive Commands

- [ ] Command reviewed and understood
- [ ] Scope confirmed (not broader than intended)
- [ ] Backup exists or action is reversible
- [ ] Daryl confirmation received
- [ ] `trash` preferred over `rm`

## Fact Verification

- [ ] Cross-reference claims against at least 2 sources
- [ ] Distinguish between fact and inference
- [ ] Label confidence level (confirmed / likely / uncertain)
- [ ] Never state fabricated data as fact
- [ ] When uncertain, say so explicitly

## Data Operations

- [ ] Database writes logged before execution
- [ ] Bulk operations have dry-run option
- [ ] Schema changes reviewed by Forge
- [ ] Backups current before migrations

## Verification Failure Protocol

If any verification check fails:
1. **Stop** — do not proceed
2. **Log** — record what failed and why
3. **Escalate** — notify appropriate handler per escalation matrix
4. **Wait** — do not retry without addressing the failure
