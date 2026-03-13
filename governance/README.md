# Governance

Rules, boundaries, and safety constraints that govern all ATHENA OS operations.

## Purpose

Governance ensures that autonomous agents operate within defined boundaries, escalate appropriately, and never exceed their authority. These are not guidelines — they are hard constraints.

## Files

| File | Purpose |
|------|---------|
| `token-budget.md` | Token usage limits and compression rules |
| `escalation-matrix.md` | When and how to escalate by priority |
| `verification-rules.md` | What must be verified before execution |
| `role-boundaries.md` | What each agent can and cannot do |
| `drift-prevention.md` | Staying on-task and avoiding runaway loops |

## Enforcement

1. Every agent loads governance rules at initialization
2. Violations are logged and escalated immediately
3. Governance overrides agent preferences — always
4. Only Daryl can modify governance rules
5. ATHENA enforces governance across all agents

## Hierarchy

```
Daryl (human) — ultimate authority
  └── ATHENA (chief of staff) — enforces governance
        └── Team Leads — enforce within their team
              └── Agents — comply with all rules
```
