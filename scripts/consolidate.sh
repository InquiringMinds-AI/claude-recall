#!/bin/bash
# consolidate.sh - Create weekly summaries from daily journals
# Run manually or schedule weekly

MEMORY_DIR="${CLAUDE_MEMORY_DIR:-$HOME/.claude/memory}"
JOURNAL_DIR="$MEMORY_DIR/journal"

# Get current week number
YEAR=$(date +%Y)
WEEK=$(date +%V)
MONTH=$(date +%m)

MONTH_DIR="$JOURNAL_DIR/$YEAR/$MONTH"
WEEK_FILE="$MONTH_DIR/week-$WEEK.md"

# Create month directory if needed
mkdir -p "$MONTH_DIR"

# Check if we have daily entries to consolidate
DAILY_COUNT=$(find "$MONTH_DIR" -maxdepth 1 -name "[0-9][0-9].md" 2>/dev/null | wc -l)

if [ "$DAILY_COUNT" -eq 0 ]; then
    echo "No daily journals to consolidate in $YEAR/$MONTH"
    exit 0
fi

echo "Found $DAILY_COUNT daily journals in $YEAR/$MONTH"

# Create week summary header
cat > "$WEEK_FILE" << EOF
# Week $WEEK Summary ($YEAR)

*Generated: $(date '+%Y-%m-%d %H:%M')*
*Covers: Week $WEEK of $YEAR*

## Daily Entries

EOF

# Append each daily entry as a section
for day_file in "$MONTH_DIR"/[0-9][0-9].md; do
    if [ -f "$day_file" ]; then
        day=$(basename "$day_file" .md)
        echo "### Day $day" >> "$WEEK_FILE"
        echo "" >> "$WEEK_FILE"
        # Include the session summary section
        sed -n '/^## Session Summary/,/^## /p' "$day_file" | head -n -1 >> "$WEEK_FILE"
        echo "" >> "$WEEK_FILE"
    fi
done

echo "Created weekly summary: $WEEK_FILE"
echo ""
echo "Reminder: Update ~/.claude/memory/index.yaml with has_weekly: true"
