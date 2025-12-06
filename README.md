# Claude Recall

**Privacy-first persistent memory for Claude Code. Local-only, human-readable.**

Claude Recall gives Claude Code long-term memory across sessions. Unlike database-backed solutions, everything is stored in plain markdown files you can read, edit, and version control.

## The Problem

Claude Code forgets everything between sessions. You end up re-explaining:
- Project context and architecture decisions
- Your preferences and coding style
- Who people are and what systems do
- What you decided last week and why

## The Solution

A hierarchical memory system that Claude automatically checks when relevant topics come up.

```
~/.claude/
├── CLAUDE.md                     # Auto-loaded instructions
└── memory/
    ├── index.yaml                # Topic index (always loaded)
    ├── active/
    │   └── working-context.md    # Current focus
    ├── entities/
    │   ├── projects/             # Project history & decisions
    │   ├── people/               # People & organizations
    │   ├── systems/              # Technical systems
    │   └── decisions/            # Key decisions & rationale
    ├── journal/
    │   └── 2025/01/              # Daily session logs
    └── archive/                  # Compressed old journals
```

## Key Features

- **No database** - Plain markdown files, human-readable
- **Privacy-first** - Everything stays local, no cloud sync
- **Auto-recall** - Claude checks memory when topics match keywords
- **Hierarchical** - Organized by type: projects, people, systems, decisions
- **Temporal** - Daily journals consolidate to weekly, then archive
- **Lightweight** - ~100KB to start, ~1MB/year typical usage

## Quick Start

### 1. Copy the templates

```bash
# Clone the repo
git clone https://github.com/InquiringMinds-AI/claude-recall.git

# Copy templates to your .claude directory
cp claude-recall/templates/CLAUDE.md ~/.claude/
cp -r claude-recall/templates/memory ~/.claude/
```

### 2. Customize the index

Edit `~/.claude/memory/index.yaml` to reflect your projects and focus areas.

### 3. Start using it

Claude will automatically:
- Load `CLAUDE.md` at session start
- Check `index.yaml` for what memories exist
- Look up relevant context when you mention tracked topics
- Prompt you to save important decisions and events

## How Auto-Recall Works

The `CLAUDE.md` file includes triggers that tell Claude when to check memory:

| Trigger | Action |
|---------|--------|
| User mentions a project name | Check `entities/projects/` |
| User mentions a person/company | Check `entities/people/` |
| User asks about past decisions | Check `entities/decisions/` |
| User says "remember", "before", "last time" | Search journals |
| Starting work that might have history | Grep memory for keywords |

## Memory Types

### Entities (Persistent Knowledge)

**Projects** - What you're building, status, key decisions
```markdown
# Project: My App
*Status: Active*

## Overview
A web app that does X...

## Key Decisions
- Using React because...
- Chose PostgreSQL over MongoDB because...
```

**People** - Contacts, preferences, relationships
```markdown
# Person: Jane Smith
- Role: Client, Acme Corp
- Prefers: Brief updates, no jargon
- Timezone: PST
```

**Systems** - Technical configurations, how things work
```markdown
# System: Production Database
- Host: db.example.com
- Type: PostgreSQL 15
- Backup: Daily at 2am UTC
```

**Decisions** - Important choices with rationale
```markdown
# Decision: Use TypeScript
*Decided: 2025-01-15*

## Choice
Migrate from JavaScript to TypeScript.

## Rationale
- Fewer runtime errors
- Better IDE support
- Team preference
```

### Journals (Temporal Record)

Daily logs capture session events:
```markdown
# Journal: 2025-01-15

## Session Summary
Implemented user authentication...

## Decisions Made
- Chose JWT over sessions

## Files Changed
- src/auth/*
```

## Maintenance

### Weekly: Consolidate journals
```bash
~/.claude/memory/scripts/consolidate.sh
```

### Quarterly: Archive old data
```bash
~/.claude/memory/scripts/archive.sh
```

### Anytime: Search memory
```bash
~/.claude/memory/scripts/search.sh "keyword"
```

## Storage Projections

| Timeframe | Estimated Size |
|-----------|----------------|
| Initial | ~100 KB |
| 1 year | ~1 MB |
| 5 years | ~5 MB |

Old journals compress well. The system is designed for multi-year use.

## Comparison with Alternatives

| Feature | Claude Recall | MCP Memory Keeper | Built-in Resume |
|---------|--------------|-------------------|-----------------|
| Storage | Markdown files | SQLite + vectors | Session-based |
| Readable | Yes, plain text | No, database | N/A |
| Editable | Yes, any editor | Via API | No |
| Privacy | Fully local | Fully local | Fully local |
| Dependencies | None | Node.js, SQLite | None |
| Semantic search | Grep/ripgrep | Vector similarity | None |
| Long-term | Yes | Yes | No |

## Contributing

Issues and PRs welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## License

MIT - See [LICENSE](LICENSE)

## About

Built by [InquiringMinds-AI](https://github.com/InquiringMinds-AI).

Questions? Open an issue or reach out at support@inquiringminds.ai.
