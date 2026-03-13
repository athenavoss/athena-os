# Retrieval-Augmented Generation (RAG)

## Pipeline
1. User message received
2. Message embedded into vector space
3. ChromaDB cosine similarity search (top 5 chunks)
4. Chunks injected into system prompt as context
5. Agent generates response with grounded knowledge

## Rules
- Always cite source when using retrieved knowledge
- If confidence < 0.7, note uncertainty
- Never present retrieved chunks as original thoughts
- Tag responses with knowledge source for traceability
