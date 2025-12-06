#!/bin/bash
# new-session.sh - Initialize a new day's journal
# Can be called at session start or manually

MEMORY_DIR="${CLAUDE_MEMORY_DIR:-$HOME/.claude/memory}"
JOURNAL_DIR="$MEMORY_DIR/journal"

YEAR=$(date +%Y)
MONTH=$(date +%m)
DAY=$(date +%d)

MONTH_DIR="$JOURNAL_DIR/$YEAR/$MONTH"
DAY_FILE="$MONTH_DIR/$DAY.md"

# Create directories if needed
mkdir -p "$MONTH_DIR"

# Create today's journal if it doesn't exist
if [ ! -f "$DAY_FILE" ]; then
    cat > "$DAY_FILE" << EOF
# Journal: $YEAR-$MONTH-$DAY

## Session Summary

(To be filled during or after session)

## What Happened

-

## Decisions Made

-

## Files Changed

-

## Blockers / Issues

-

## Tomorrow

-

## Notes

EOF
    echo "Created new journal: $DAY_FILE"
else
    echo "Journal exists: $DAY_FILE"
fi

# Show memory status
echo ""
echo "Memory Status:"
echo "  Index: $(wc -l < "$MEMORY_DIR/index.yaml" 2>/dev/null || echo 0) lines"
echo "  Entities: $(find "$MEMORY_DIR/entities" -name "*.md" 2>/dev/null | wc -l) files"
echo "  Journal days: $(find "$JOURNAL_DIR" -name "[0-9][0-9].md" 2>/dev/null | wc -l)"
echo "  Archives: $(ls "$MEMORY_DIR/archive"/*.tar.gz 2>/dev/null | wc -l)"

# Show active focus if set
if [ -f "$MEMORY_DIR/index.yaml" ]; then
    FOCUS=$(grep -A1 'project:' "$MEMORY_DIR/index.yaml" 2>/dev/null | tail -1 | tr -d ' ')
    if [ -n "$FOCUS" ] && [ "$FOCUS" != "null" ]; then
        echo "  Active focus: $FOCUS"
    fi
fi
