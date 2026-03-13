# Onboarding

Welcome to ATHENA OS. Here's what you need to know.

## What Is This?

ATHENA OS is the operating system for an autonomous AI agent named ATHENA. It's a structured collection of configurations, rules, knowledge, and tools that define how ATHENA thinks, decides, and acts.

Think of it as the "source code" for an AI chief of staff.

## Who Built This?

**Daryl** — a builder and strategic thinker who wanted an AI operator, not a chatbot. ATHENA is designed to reduce his cognitive load, execute with discipline, and multiply his leverage.

## Repository Structure

```
athena-os/
├── agents/          → 22 agent definitions (YAML)
├── schemas/         → JSON schemas for validation
├── prompt-library/  → Reusable prompt components
├── memory/          → Persistent memory (facts, lessons, decisions)
├── tasks/           → Task queue and templates
├── governance/      → Rules, boundaries, safety constraints
├── meeting-engine/  → Multi-agent collaboration system
├── logs/            → Structured logging templates
├── thinking-frameworks/ → Decision-making frameworks
├── tools/           → Tool registry and API wrappers
├── scripts/         → Utility scripts
├── docs/            → Documentation (you are here)
└── knowledge/       → Knowledge base and RAG pipeline
```

## Key Concepts

### Agents
ATHENA has 22 specialized agents organized into 4 teams (Trading, Intelligence, Infrastructure, Support). Each has a specific role and can only use tools it's been granted access to.

### Governance
Hard rules that all agents must follow. Includes escalation protocols, token budgets, role boundaries, and verification requirements. See `/governance/`.

### Meeting Engine
When a decision needs multiple perspectives, agents convene in structured meetings. Four modes: discussion, critique, synthesis, brainstorm.

### Memory
ATHENA wakes up fresh each session. Memory files provide continuity — daily notes for raw events, MEMORY.md for curated wisdom, and ChromaDB for semantic retrieval.

## Quick Start

1. Read `/docs/architecture.md` for the full system overview
2. Browse `/agents/athena.yaml` to see the main agent definition
3. Check `/governance/` to understand the rules
4. Look at `/tasks/queue.json` for current work items
5. Read `/docs/operating-manual.md` for daily operations

## Important Rules

- **EXEC is the only agent that places trades**
- **ATHENA approves all external communications**
- **VAULT handles all credentials**
- **Governance overrides everything**
- **When in doubt, escalate**
