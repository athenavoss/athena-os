# ChromaDB Wrapper

Local vector database for semantic search and knowledge retrieval.

## Setup

ChromaDB runs locally. No external API costs for storage/retrieval (only for embedding generation).

## Collections

| Collection | Purpose | Document Type |
|------------|---------|---------------|
| `knowledge` | Core knowledge base | Chunked reference docs |
| `lessons` | Lessons learned from operations | Lesson entries |
| `strategies` | Trading strategy documentation | Strategy docs |
| `memory` | Long-term memory entries | Memory snapshots |

## Embedding

- **Model:** OpenAI `text-embedding-3-small`
- **Dimensions:** 1536
- **Cost:** $0.0001 per 1K tokens (very cheap)

## Chunk Strategy

- **Chunk size:** 500 tokens
- **Overlap:** 50 tokens (10% overlap)
- **Metadata preserved:** source, date, category, author, confidence

### Why These Settings

- 500 tokens fits well in context windows without wasting space
- 50-token overlap prevents losing context at chunk boundaries
- Metadata enables filtered queries (e.g., only search "strategies" category)

## Retrieval

Default: **Top 5 results** by cosine similarity.

```python
results = collection.query(
    query_texts=["your question here"],
    n_results=5,
    where={"category": "strategies"}  # optional filter
)
```

## Best Practices

1. **Always include metadata** — bare documents without context are less useful
2. **Deduplicate before adding** — check if document already exists by ID
3. **Use filters** — narrow search space with metadata `where` clauses
4. **Review relevance** — top 5 isn't always top 5 *relevant*; agents should assess
5. **Re-embed on update** — if a document changes, delete and re-add

## Maintenance

- Periodically audit collections for stale/outdated documents
- Track embedding costs in token usage logs
- Back up ChromaDB directory regularly
