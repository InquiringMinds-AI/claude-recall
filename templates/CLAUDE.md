# Claude Code Instructions

## Memory System

This project uses Claude Recall for persistent memory across sessions.

### On Session Start

1. Read `~/.claude/memory/index.yaml` to understand what memories exist
2. Read `~/.claude/memory/active/working-context.md` for current focus
3. Check if today's journal exists: `~/.claude/memory/journal/YYYY/MM/DD.md`

### When to Recall (Check Memory Without Being Asked)

- User mentions a **project name** → check `memory/entities/projects/`
- User mentions a **person or company** → check `memory/entities/people/`
- User asks about a **past decision** → check `memory/entities/decisions/`
- User says "remember", "before", "last time", "we discussed" → search journal
- Starting work that **might have history** → grep memory for keywords
- Making a **decision that could contradict past choices** → check decisions/

### When to Write Memory

- **New project started** → create `memory/entities/projects/{name}.md`
- **Important decision made** → create `memory/entities/decisions/{topic}.md`
- **Significant event** → append to today's journal
- **User explicitly says "remember this"** → file appropriately
- **Session ending with notable work** → update working-context.md

### Index Updates

After writing any memory file, update `~/.claude/memory/index.yaml` with:
- New topics/keywords
- Updated timestamps
- File references

## Maintenance Reminders

If storage is tight or it's been a while:
- Suggest running `~/.claude/memory/scripts/consolidate.sh`
- Old journals can be archived with `~/.claude/memory/scripts/archive.sh`

---

# Project-Specific Instructions

<!-- Add your project preferences, coding standards, and workflows below -->
