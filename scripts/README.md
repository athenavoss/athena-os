# Scripts

Utility scripts for ATHENA OS maintenance and validation.

## Available Scripts

| Script | Purpose | Usage |
|--------|---------|-------|
| `sync-memory.sh` | Sync memory files from workspace to repo | `./scripts/sync-memory.sh` |
| `validate-schemas.sh` | Validate JSON files against schemas | `./scripts/validate-schemas.sh` |

## Running

```bash
# Make executable
chmod +x scripts/*.sh

# Run from repo root
./scripts/sync-memory.sh
./scripts/validate-schemas.sh
```

## Adding Scripts

1. Place in `/scripts/`
2. Add shebang (`#!/bin/bash`)
3. Make executable (`chmod +x`)
4. Document in this README
5. Use `set -euo pipefail` for safety
