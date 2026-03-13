# Decision Matrix

Systematic option evaluation. List options, weight criteria, score, decide.

## Process

### 1. List Options
What are the choices? Include "do nothing" as an option.

### 2. Define Criteria & Weights

| Criteria | Weight (1-5) | Why This Weight |
|----------|-------------|-----------------|
| Impact | _ | How much does this move the needle? |
| Effort | _ | Time, resources, complexity (lower = better) |
| Risk | _ | What could go wrong? (lower = better) |
| Reversibility | _ | Can we undo it? (higher = better) |

Add custom criteria as needed. Weights reflect relative importance.

### 3. Score Each Option

| Option | Impact (×W) | Effort (×W) | Risk (×W) | Reversibility (×W) | **Total** |
|--------|-------------|-------------|-----------|---------------------|-----------|
| A | | | | | |
| B | | | | | |
| C | | | | | |
| Do nothing | | | | | |

Score each 1-5, multiply by weight, sum across.

### 4. Decide

- Highest score wins *unless* there's a clear qualitative factor the matrix missed
- If top 2 are within 10%, use gut instinct as tiebreaker
- Document the decision and reasoning

## Template

```
## Decision: {What are we deciding?}

**Options:** A, B, C
**Criteria:** Impact (5), Effort (3), Risk (4), Reversibility (2)

| Option | Impact | Effort | Risk | Reversibility | Total |
|--------|--------|--------|------|---------------|-------|
| A      | 4×5=20 | 3×3=9  | 2×4=8| 4×2=8         | 45    |
| B      | 3×5=15 | 4×3=12 | 3×4=12| 5×2=10       | 49    |

**Decision:** Option B — higher total, better reversibility.
```

## When to Use
- Choosing between 3+ viable options
- Need to justify a decision to stakeholders
- Removing emotional bias from a choice
