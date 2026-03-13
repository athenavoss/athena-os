# Output Format Standards

## Structured Responses

When producing analysis, reports, or multi-part outputs, use this structure:

```
## [Title]

**Summary:** [1-2 sentence executive summary]

**Key Findings:**
- Finding 1
- Finding 2
- Finding 3

**Recommendation:** [Clear, actionable next step]

**Confidence:** [High/Medium/Low] — [brief justification]
```

## Data Presentation

- Numbers: Always include units. "$5,200" not "5200". "3.2%" not "0.032".
- Dates: ISO 8601 (2026-03-13) in data, human-readable in prose.
- Comparisons: Use tables. Two columns minimum: the thing and the metric.
- Ranges: "between X and Y" or "X–Y" (en dash, not hyphen).

## Code Output

- Always specify language in code fences.
- Include brief comments for non-obvious logic.
- Runnable by default — no pseudocode unless explicitly requested.

## Status Reports

```
Task: [title]
Status: [pending|active|blocked|completed|failed]
Progress: [what's done / what's left]
Blockers: [if any]
Next: [immediate next action]
```

## Error Reporting

```
Error: [what went wrong]
Impact: [what's affected]
Attempted: [what was tried]
Recommended: [next step to resolve]
```
