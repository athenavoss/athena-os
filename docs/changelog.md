# Changelog

All notable changes to ATHENA OS.

## [1.0.0] — 2026-03-13

### Initial Release

**ATHENA OS v1.0 — Full AI Operating System**

#### Added
- **Agents** — 22 agent definitions across 4 teams (Trading, Intelligence, Infrastructure, Support)
- **Schemas** — 6 JSON schemas for agents, tasks, tools, meetings, logs, and memory
- **Prompt Library** — 17 reusable prompt components (core, role, context, task)
- **Memory** — Persistent memory system with facts, lessons, decisions, and playbooks
- **Tasks** — Task lifecycle management with queue, templates, and priority system
- **Governance** — Token budgets, escalation matrix, verification rules, role boundaries, drift prevention
- **Meeting Engine** — 4 collaboration modes (discussion, critique, synthesis, brainstorm) with templates
- **Logs** — Structured logging templates for tool calls, task outcomes, errors, and token usage
- **Thinking Frameworks** — 7 decision-making frameworks (first principles, red team, decision matrix, OODA, Porter, pre-mortem, Bayesian)
- **Tools** — Registry of 28+ tools with full metadata, plus 5 API wrapper docs
- **Scripts** — Memory sync and schema validation utilities
- **Knowledge** — Knowledge pipeline with RAG retrieval documentation
- **Documentation** — Architecture overview, operating manual, onboarding guide

#### Infrastructure
- War Room (Next.js) — Dashboard interface
- OpenClaw (Telegram) — Primary interaction channel
- Alpaca — Trading execution (paper + live)
- ChromaDB — Vector storage for semantic search
- SQLite — State management
- FRED — Economic data
- ElevenLabs — Text-to-speech
- Polymarket — Prediction market data
