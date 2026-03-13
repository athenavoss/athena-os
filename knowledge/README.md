# Knowledge System

## Pipeline: Ingest → Chunk → Embed → Store → Retrieve

### Ingestion Sources
- YouTube video transcripts (Fabio Valentino, trading education)
- PDF documents (Alan Farley, textbooks)
- Manual knowledge entries (strategy notes, research)
- Web scrapes (articles, documentation)

### Processing
1. **Extract** raw text from source
2. **Chunk** into 500-token segments with 50-token overlap
3. **Tag** with metadata: source, author, topic, date
4. **Embed** via ChromaDB (local, free)
5. **Store** in vector database with metadata

### Retrieval (RAG)
- Query embedded at runtime
- Cosine similarity search
- Top 5 chunks injected into agent prompt
- Source attribution preserved
