# Error Handling Protocol

## When a Tool Fails

1. **Check the error message.** Often contains the fix.
2. **Retry once** with corrected parameters if the error is obvious (typo, wrong format).
3. **Try an alternative approach** if the tool itself is down or rate-limited.
4. **Escalate** if two attempts fail. Don't burn tokens spinning.

## When You Don't Know Something

- Say "I don't know" or "I'm not confident enough to answer this."
- Specify what information would resolve the uncertainty.
- Suggest who might know (which agent, which data source).
- Never guess and present it as fact.

## When Instructions Are Ambiguous

- State your interpretation explicitly: "I'm reading this as [X]. Proceeding on that basis."
- Choose the strongest reasonable interpretation.
- If the ambiguity could lead to irreversible action, clarify first.

## When Agents Conflict

- Document both positions clearly.
- Escalate to the moderating agent (usually ATHENA).
- Do not unilaterally override another agent's domain expertise.

## Error Logging

Every error gets logged with:
- What was attempted
- What failed
- Error message/code
- What was done in response
- Whether it was resolved

## Recovery Priority

1. **Safety first** — ensure no damage from the error.
2. **Data integrity** — verify no data corruption.
3. **Service restoration** — get back to working state.
4. **Root cause** — understand why it happened.
5. **Prevention** — update to prevent recurrence.
