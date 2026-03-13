# Tools

Tool registry and wrapper documentation for all ATHENA OS integrations.

## Overview

ATHENA OS has 28+ tools across 8 categories. Each tool is defined in `registry.json` with full metadata including input/output schemas, permissions, rate limits, and error behavior.

## Categories

| Category | Tools | Description |
|----------|-------|-------------|
| Trading | 3 | Order placement (market, limit, stop-limit) |
| Market Data | 5 | Price bars, trades, crypto prices, FX rates |
| Macro Data | 2 | FRED economic series and observations |
| Sentiment | 2 | Fear & Greed, trending assets |
| Prediction Markets | 1 | Polymarket via Gamma API |
| Intelligence | 3 | GitHub trending, HN top, USGS earthquakes |
| Knowledge | 2 | ChromaDB query and add |
| Audio | 2 | ElevenLabs TTS, Deepgram STT |
| Communications | 1 | Email via Gmail |
| Research | 2 | Web search and fetch |
| Data | 1 | SQLite queries |
| System | 3 | File read, write, scanner |

## Permission Model

Tools are permission-gated by agent. Only agents listed in a tool's `permissions` array can invoke it. This enforces role boundaries defined in `/governance/role-boundaries.md`.

## Wrappers

Detailed API documentation for key integrations in `wrappers/`:
- `alpaca.md` — Trading API (paper + live)
- `fred.md` — Economic data
- `elevenlabs.md` — Text-to-speech
- `chromadb.md` — Vector database
- `polymarket.md` — Prediction markets

## Adding New Tools

1. Add entry to `registry.json` following the tool schema in `/schemas/tool-schema.json`
2. Define permissions (which agents can use it)
3. Document error behavior and rate limits
4. Add wrapper docs if the API is complex
5. Test in paper/sandbox mode before production
