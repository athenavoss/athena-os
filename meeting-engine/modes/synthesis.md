# Synthesis Mode

Data integration mode. Multiple agents contribute their domain expertise, ATHENA synthesizes into a unified recommendation.

## Structure

1. **Moderator frames** — States what synthesis is needed and what data each participant should provide
2. **Data round** — Each agent provides their domain-specific data/analysis (structured format preferred)
3. **Clarification** — Moderator asks follow-up questions to resolve gaps or conflicts
4. **Synthesis** — ATHENA integrates all inputs into a single coherent recommendation
5. **Validation** — Participants confirm their data was represented accurately

## Rules

- Each agent contributes only from their domain — don't speculate outside your expertise
- Data must include confidence level (high/medium/low)
- Conflicts between data sources are flagged, not hidden
- Synthesis must weight inputs by confidence and relevance
- Final output includes: recommendation, supporting data, dissents, confidence level

## Output Format

```
## Synthesis: {Topic}
**Recommendation:** {Clear action}
**Confidence:** {high/medium/low}
**Supporting data:**
- {Agent}: {Key finding}
- {Agent}: {Key finding}
**Conflicts/Dissents:**
- {Description}
**Action items:**
- {Next step} → {Owner}
```

## When to Use

- Daily market briefings (combine quant + macro + sentiment + flow)
- Portfolio review (combine risk + positions + strategy performance)
- Any situation requiring a unified view from multiple data sources
