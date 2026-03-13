#!/bin/bash
set -euo pipefail

# sync-memory.sh — Copy memory files from OpenClaw workspace to ATHENA OS repo
# Usage: ./scripts/sync-memory.sh [workspace_path] [repo_path]

WORKSPACE="${1:-$HOME/.openclaw/workspace}"
REPO="${2:-$(cd "$(dirname "$0")/.." && pwd)}"

MEMORY_SRC="$WORKSPACE/memory"
MEMORY_DST="$REPO/memory"

echo "=== ATHENA OS Memory Sync ==="
echo "Source:      $MEMORY_SRC"
echo "Destination: $MEMORY_DST"
echo ""

# Check source exists
if [ ! -d "$MEMORY_SRC" ]; then
    echo "ERROR: Source directory not found: $MEMORY_SRC"
    exit 1
fi

# Create destination structure if needed
mkdir -p "$MEMORY_DST/facts"
mkdir -p "$MEMORY_DST/lessons"
mkdir -p "$MEMORY_DST/decisions"
mkdir -p "$MEMORY_DST/playbooks"

# Sync files (preserve timestamps, don't delete extras in dest)
rsync -av --update "$MEMORY_SRC/" "$MEMORY_DST/" 2>/dev/null || {
    # Fallback to cp if rsync not available
    echo "rsync not available, using cp..."
    cp -ru "$MEMORY_SRC/"* "$MEMORY_DST/" 2>/dev/null || true
}

# Count synced files
FILE_COUNT=$(find "$MEMORY_DST" -type f -name "*.json" -o -name "*.md" | wc -l | tr -d ' ')
echo ""
echo "Synced $FILE_COUNT memory files."
echo "Done."
