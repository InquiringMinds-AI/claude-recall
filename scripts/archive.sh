#!/bin/bash
# archive.sh - Archive old journal entries to save space
# Compresses journals older than 3 months

MEMORY_DIR="${CLAUDE_MEMORY_DIR:-$HOME/.claude/memory}"
JOURNAL_DIR="$MEMORY_DIR/journal"
ARCHIVE_DIR="$MEMORY_DIR/archive"

# Create archive directory if needed
mkdir -p "$ARCHIVE_DIR"

# Calculate cutoff (3 months ago)
# Works on both GNU and BSD date
if date -d "3 months ago" &>/dev/null; then
    # GNU date
    CUTOFF_YEAR=$(date -d "3 months ago" +%Y)
    CUTOFF_MONTH=$(date -d "3 months ago" +%m)
else
    # BSD date (macOS)
    CUTOFF_YEAR=$(date -v-3m +%Y)
    CUTOFF_MONTH=$(date -v-3m +%m)
fi

echo "Archiving journals before $CUTOFF_YEAR-$CUTOFF_MONTH"
echo "Archive directory: $ARCHIVE_DIR"
echo ""

# Find directories to archive
ARCHIVED=0
for year_dir in "$JOURNAL_DIR"/[0-9][0-9][0-9][0-9]; do
    [ -d "$year_dir" ] || continue
    year=$(basename "$year_dir")

    for month_dir in "$year_dir"/[0-9][0-9]; do
        [ -d "$month_dir" ] || continue
        month=$(basename "$month_dir")

        # Check if this month is before cutoff
        if [ "$year$month" -lt "$CUTOFF_YEAR$CUTOFF_MONTH" ]; then
            archive_name="$year-$month.tar.gz"

            if [ ! -f "$ARCHIVE_DIR/$archive_name" ]; then
                echo "Archiving $year/$month..."
                tar -czf "$ARCHIVE_DIR/$archive_name" -C "$JOURNAL_DIR" "$year/$month"

                if [ $? -eq 0 ]; then
                    echo "  Created: $archive_name"
                    rm -rf "$month_dir"
                    echo "  Removed original directory"
                    ARCHIVED=$((ARCHIVED + 1))
                else
                    echo "  ERROR: Archive failed for $year/$month"
                fi
            else
                echo "Skipping $year/$month - archive already exists"
            fi
        fi
    done

    # Remove empty year directories
    rmdir "$year_dir" 2>/dev/null
done

echo ""
echo "Archived $ARCHIVED month(s)"
echo ""
echo "Current archives:"
ls -lh "$ARCHIVE_DIR"/*.tar.gz 2>/dev/null || echo "  (none)"
echo ""
echo "Reminder: Update ~/.claude/memory/index.yaml archives section"
