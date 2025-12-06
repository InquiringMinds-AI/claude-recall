#!/bin/bash
# search.sh - Search memory for keywords
# Usage: search.sh <keyword> [keyword2] ...

MEMORY_DIR="${CLAUDE_MEMORY_DIR:-$HOME/.claude/memory}"

if [ $# -eq 0 ]; then
    echo "Usage: search.sh <keyword> [keyword2] ..."
    echo "Searches all memory files for matching content"
    echo ""
    echo "Environment: CLAUDE_MEMORY_DIR (default: ~/.claude/memory)"
    exit 1
fi

# Build search pattern
PATTERN="$1"
shift
for arg in "$@"; do
    PATTERN="$PATTERN|$arg"
done

echo "Searching for: $PATTERN"
echo "In: $MEMORY_DIR"
echo "================================"

# Check if ripgrep is available, fall back to grep
if command -v rg &> /dev/null; then
    SEARCH_CMD="rg"
else
    SEARCH_CMD="grep -r"
fi

# Search entities
echo ""
echo "=== Entities ==="
$SEARCH_CMD -l -i "$PATTERN" "$MEMORY_DIR/entities" 2>/dev/null | while read -r file; do
    echo "  ${file#$MEMORY_DIR/}"
done

# Search active
echo ""
echo "=== Active Context ==="
$SEARCH_CMD -l -i "$PATTERN" "$MEMORY_DIR/active" 2>/dev/null | while read -r file; do
    echo "  ${file#$MEMORY_DIR/}"
done

# Search journals
echo ""
echo "=== Journals ==="
$SEARCH_CMD -l -i "$PATTERN" "$MEMORY_DIR/journal" 2>/dev/null | while read -r file; do
    echo "  ${file#$MEMORY_DIR/}"
done

# Show context from first match
echo ""
echo "=== First Match Context ==="
if command -v rg &> /dev/null; then
    rg -i -m 1 -C 2 "$PATTERN" "$MEMORY_DIR" 2>/dev/null | head -20
else
    grep -r -i -m 1 -C 2 "$PATTERN" "$MEMORY_DIR" 2>/dev/null | head -20
fi
