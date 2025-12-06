# System: Production Database

*Created: 2025-01-01*

## Overview

PostgreSQL database for production environment.

## Connection

| Property | Value |
|----------|-------|
| Type | PostgreSQL 15 |
| Host | db.example.com |
| Port | 5432 |
| Database | myapp_prod |

## Access

- Credentials in password manager under "Prod DB"
- VPN required for direct access
- Read replica available at db-replica.example.com

## Backup Schedule

- Full backup: Daily at 2am UTC
- WAL archiving: Continuous
- Retention: 30 days

## Key Tables

- `users` - User accounts
- `orders` - Transaction records
- `products` - Product catalog

## Common Operations

```sql
-- Check connection count
SELECT count(*) FROM pg_stat_activity;

-- Check database size
SELECT pg_size_pretty(pg_database_size('myapp_prod'));
```

## Troubleshooting

| Issue | Solution |
|-------|----------|
| Connection timeout | Check VPN, verify security group |
| Slow queries | Check `pg_stat_statements`, add indexes |

## Related

- See: `projects/example-project.md`
