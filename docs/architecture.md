# Architecture

Full system overview of ATHENA's operating infrastructure.

## System Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                        DARYL (Human)                         │
│                    Principal Operator                         │
└──────────────┬──────────────────────┬───────────────────────┘
               │                      │
       ┌───────▼───────┐      ┌──────▼──────┐
       │   Telegram     │      │  War Room    │
       │  (OpenClaw)    │      │  (Next.js)   │
       │  Primary CLI   │      │  Dashboard   │
       └───────┬───────┘      └──────┬──────┘
               │                      │
               └──────────┬───────────┘
                          │
              ┌───────────▼───────────┐
              │      ATHENA (COS)      │
              │   Chief of Staff       │
              │   Orchestrator         │
              └───────────┬───────────┘
                          │
        ┌─────────────────┼─────────────────┐
        │                 │                 │
  ┌─────▼─────┐   ┌──────▼──────┐   ┌─────▼─────┐
  │  Trading   │   │ Intelligence │   │  Infra    │
  │  Team (6)  │   │  Team (5)    │   │  Team (6) │
  └─────┬─────┘   └──────┬──────┘   └─────┬─────┘
        │                 │                 │
   ┌────┴────┐      ┌────┴────┐      ┌────┴────┐
   │ Alpaca  │      │ChromaDB │      │ SQLite  │
   │ (Trade) │      │(Vectors)│      │ (State) │
   └─────────┘      └─────────┘      └─────────┘
```

## Components

### 1. War Room (Next.js Dashboard)
- Real-time portfolio visualization
- Agent status monitoring
- Task queue management
- Meeting engine UI
- Memory browser

### 2. OpenClaw (Telegram Interface)
- Primary interaction channel
- Natural language commands
- Heartbeat system
- Alert delivery
- Voice messages via ElevenLabs

### 3. GitHub (ATHENA OS Repository)
- Agent definitions (22 YAML files)
- Governance rules
- Knowledge base
- Schemas and templates
- Version-controlled operating system

## Agents: 22 Total, 4 Teams

### Trading Team (6)
| Agent | Role |
|-------|------|
| QUANT | Quantitative analysis, signals, scanning |
| RISK | Risk management, position limits, drawdown |
| FLOW | Order flow analysis, institutional activity |
| EXEC | Trade execution (ONLY agent that trades) |
| BANKROLL | Position sizing, Kelly criterion |
| SHARP | Edge analysis, strategy performance |

### Intelligence Team (5)
| Agent | Role |
|-------|------|
| HORIZON | Research, deep dives, synthesis |
| MACRO | Macroeconomic analysis, FRED data |
| PULSE | Market sentiment, social signals |
| PRISM | Alternative data, unconventional sources |
| SPARK | Creative ideation, strategy brainstorming |

### Infrastructure Team (6)
| Agent | Role |
|-------|------|
| FORGE | Build, code, deploy |
| NEXUS | Architecture, system design |
| SENTINEL | Monitoring, alerts, health checks |
| VAULT | Secrets management, credentials |
| CIPHER | Security, encryption |
| VECTOR | Embeddings, RAG pipeline |

### Support & Special (5)
| Agent | Role |
|-------|------|
| RELAY | External communications |
| GENESIS | Agent creation, onboarding |
| STATS | Performance analytics |
| SITUATIONAL | Context awareness, environment |
| ATHENA | Chief of Staff, orchestrator |

## Trading Strategies (7)

1. **Momentum Breakout** — High-volume breakouts from consolidation
2. **Mean Reversion** — Oversold/overbought bounce plays
3. **Order Flow** — Trade with institutional activity
4. **Trend Following** — Ride established trends with trailing stops
5. **Volatility Squeeze** — Bollinger Band compression plays
6. **Gap Fill** — Fade or follow opening gaps
7. **Macro Event** — Position around economic releases

## Data Stack

| Layer | Technology | Purpose |
|-------|-----------|---------|
| Vector DB | ChromaDB | Semantic search, knowledge retrieval |
| State DB | SQLite | Task state, logs, metrics |
| Trading | Alpaca API | Order execution, market data |
| Macro Data | FRED API | Economic indicators |
| Sentiment | Polymarket, CoinGecko | Market sentiment |
| TTS | ElevenLabs | Voice output |
| STT | Deepgram | Voice input |
