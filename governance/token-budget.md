# Token Budget

## Hard Limits

- **Max 80 tokens per agent response** — be concise or be wrong
- Compression triggers at **75% context window** utilization
- If context exceeds 75%, summarize prior exchanges before continuing

## Rules

1. **Batch similar requests** — don't make 5 calls when 1 will do
2. **Never repeat reasoning** — state conclusion, reference prior reasoning
3. **Lead with the answer** — supporting detail follows, not precedes
4. **Strip filler** — no "I think", "it seems like", "in my opinion"
5. **Structured > prose** — tables, lists, and key-value pairs compress better

## Compression Strategy

When context is getting full:

1. Summarize conversation history into key decisions and open items
2. Drop verbose tool outputs — keep only results
3. Collapse repeated patterns into references
4. Archive completed task context to memory

## Cost Awareness

- Every token costs money and latency
- Prefer smaller models for simple tasks (routing, classification)
- Reserve large models for reasoning-heavy work (strategy, critique)
- Log token usage per agent per task for optimization
