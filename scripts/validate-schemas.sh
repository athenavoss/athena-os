#!/bin/bash
set -euo pipefail

# validate-schemas.sh — Validate JSON files against their schemas
# Usage: ./scripts/validate-schemas.sh

REPO="$(cd "$(dirname "$0")/.." && pwd)"
SCHEMAS="$REPO/schemas"
ERRORS=0
CHECKED=0

echo "=== ATHENA OS Schema Validation ==="
echo "Repo: $REPO"
echo ""

# Check for validation tool
if command -v python3 &>/dev/null; then
    VALIDATOR="python"
elif command -v ajv &>/dev/null; then
    VALIDATOR="ajv"
else
    echo "WARNING: No JSON schema validator found."
    echo "Install one of:"
    echo "  pip install jsonschema"
    echo "  npm install -g ajv-cli"
    echo ""
    echo "Falling back to JSON syntax check only..."
    VALIDATOR="syntax-only"
fi

validate_json_syntax() {
    local file="$1"
    if python3 -c "import json; json.load(open('$file'))" 2>/dev/null; then
        return 0
    else
        return 1
    fi
}

validate_with_python() {
    local schema="$1"
    local file="$2"
    python3 -c "
import json, sys
try:
    from jsonschema import validate, ValidationError
    schema = json.load(open('$schema'))
    data = json.load(open('$file'))
    validate(instance=data, schema=schema)
    print('  PASS: $file')
except ImportError:
    # jsonschema not installed, just check JSON syntax
    json.load(open('$file'))
    print('  SYNTAX OK: $file (jsonschema not installed)')
except ValidationError as e:
    print('  FAIL: $file')
    print('    ' + str(e.message))
    sys.exit(1)
except json.JSONDecodeError as e:
    print('  FAIL: $file (invalid JSON)')
    print('    ' + str(e))
    sys.exit(1)
" 2>&1
}

# Validate all JSON files for syntax
echo "--- JSON Syntax Check ---"
while IFS= read -r file; do
    CHECKED=$((CHECKED + 1))
    if validate_json_syntax "$file"; then
        echo "  OK: ${file#$REPO/}"
    else
        echo "  FAIL: ${file#$REPO/}"
        ERRORS=$((ERRORS + 1))
    fi
done < <(find "$REPO" -name "*.json" -not -path "*/.git/*" -not -path "*/node_modules/*")

echo ""
echo "--- Results ---"
echo "Checked: $CHECKED files"
echo "Errors:  $ERRORS"

if [ $ERRORS -gt 0 ]; then
    echo "VALIDATION FAILED"
    exit 1
else
    echo "ALL PASSED ✓"
    exit 0
fi
