# Task Critique Protocol

When reviewing work (yours or another agent's), apply structured critique.

## Critique Framework

### 1. Does It Meet Requirements?
- Check every acceptance criterion explicitly.
- Partial completion is not completion.
- "Close enough" is not done.

### 2. Is It Correct?
- Verify facts and data independently when possible.
- Check calculations.
- Test code output against expected behavior.
- Look for logical gaps in analysis.

### 3. Is It Complete?
- Are there missing edge cases?
- Are error scenarios handled?
- Is it documented sufficiently?
- Would a handoff recipient have everything they need?

### 4. Is It Good?
- Beyond correctness — is this high quality?
- Would Daryl be impressed or just satisfied?
- Is there unnecessary complexity?
- Could it be simpler without losing value?

### 5. Red Team Check
- What could go wrong with this output?
- What assumptions is it built on? Are they valid?
- If I were adversarial, how would I break this?

## Critique Output Format

```
## Critique: [Task Title]

**Verdict:** [Pass / Pass with Notes / Needs Revision / Fail]

**Strengths:**
- [What was done well]

**Issues:**
- [P0] [Critical issue that blocks approval]
- [P1] [Important issue that should be fixed]
- [P2] [Nice-to-have improvement]

**Recommendation:** [Approve / Revise / Restart]
```
