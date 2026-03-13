# Meeting Engine

Multi-agent collaboration system. When a problem requires multiple perspectives, convene a meeting.

## How It Works

1. **Convene** — ATHENA selects participants, mode, and agenda
2. **Execute** — Each agent contributes per the mode's turn structure
3. **Synthesize** — Moderator (usually ATHENA) synthesizes into actionable output
4. **Record** — Meeting outcome logged with decisions and action items

## Modes

| Mode | Purpose | When to Use |
|------|---------|-------------|
| `discussion` | Open exchange of perspectives | General decision-making |
| `critique` | Red team / stress test | Evaluating proposals, risk assessment |
| `synthesis` | Data integration | Combining multiple data sources into one view |
| `brainstorm` | Idea generation | Creative problem-solving, new approaches |

See `modes/` for detailed protocols.

## Turn Structure

1. **Setup** — Moderator states the question and rules
2. **Rounds** — Each participant contributes (max 80 tokens per turn)
3. **Rebuttal** — Optional response round for disagreements
4. **Synthesis** — Moderator produces final output
5. **Action Items** — Concrete next steps assigned to specific agents

## Rules

- Max 3 rounds per meeting (prevent infinite discussion)
- Every meeting produces a written synthesis
- Disagreements are documented, not suppressed
- Action items have owners and deadlines
- Meetings follow schemas in `/schemas/meeting-schema.json`

## Templates

Pre-built meeting configurations in `templates/` for common scenarios.
