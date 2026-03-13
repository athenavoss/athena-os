# Red Team Thinking

Assign yourself the adversarial role. Your job: break it.

## Process

### 1. State the Proposal
Clearly define what's being evaluated. Steelman it — understand its strongest form.

> **Proposal:** _____

### 2. Attack Vectors
Systematically challenge from multiple angles:

**What would break this?**
- Technical failure: _____
- Market condition: _____
- Human error: _____
- Edge case: _____

**What's the worst case?**
- If everything goes wrong simultaneously: _____
- Maximum downside: _____
- Recovery difficulty: _____

**What are we not seeing?**
- Second-order effects: _____
- Hidden dependencies: _____
- Assumptions disguised as facts: _____

### 3. Severity Assessment

| Vulnerability | Likelihood | Impact | Mitigation |
|--------------|------------|--------|------------|
| | High/Med/Low | High/Med/Low | |

### 4. Verdict

- **Proceed as-is:** Risks are acceptable and mitigated
- **Proceed with modifications:** Address specific vulnerabilities first
- **Reject:** Fundamental flaws that can't be mitigated

## Red Team Questions (Quick Version)

1. What assumption, if wrong, would make this fail completely?
2. What happened the last time someone tried this?
3. If I were betting against this, what would I exploit?
4. What does this look like in 6 months if we're wrong?
5. Who loses if this succeeds, and how will they react?

## When to Use
- Before any P0/P1 decision
- Before deploying to production
- Before entering a large position
- Anytime confidence is suspiciously high
