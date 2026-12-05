# Fitness Club Management System

A relational database project for the **Advanced Database Theory** course, developed using PostgreSQL 16.3 and pgAdmin 4.

## Overview

The database manages fitness club clients, membership cards, payments, gyms, sports, coaches, employees, training sessions, and feedback. The project contains 13 core tables and two auxiliary JSON tables.

## Project scope

| Part | Topic |
| --- | --- |
| 0 | Database Implementation |
| 1 | PostgreSQL with CSV format |
| 2 | PostgreSQL with JSON format |
| 3 | Window functions |
| 4 | Window functions (continuation) |
| 5 | Roles |
| 6 | Privileges |
| 7 | Transactions |
| 8 | Indexes |
| 9 | System Catalogs and Information Functions |
| 10 | Database Activity Monitoring |
| 11 | Backup and Recovery |

## Repository structure

- `sql/roles.sql` — creates two group roles, four login roles and group memberships. No passwords are included.
- `sql/database.sql` — plain SQL dump containing the database schema, demonstration records, constraints, sequences, indexes and table privileges.

## Restore the database

Requirements: PostgreSQL 16, the `psql` command-line client, the `pg_stat_statements` extension files and access to a PostgreSQL administrator account.

Run these commands from the repository root on a fresh PostgreSQL instance, using an administrator account (shown here as `postgres`):

```sh
psql -U postgres -d postgres -v ON_ERROR_STOP=1 -f sql/roles.sql
psql -U postgres -d postgres -v ON_ERROR_STOP=1 -c "CREATE DATABASE fitness_club;"
psql -U postgres -d fitness_club -v ON_ERROR_STOP=1 -f sql/database.sql
```

Do not run `roles.sql` again if the roles already exist. Assign passwords locally only if login is needed. Do not commit passwords to the repository. The plain dump contains `COPY FROM stdin` data, so use `psql` rather than pasting the entire script into the pgAdmin Query Tool.

For activity monitoring, configure `shared_preload_libraries` to include `pg_stat_statements` (preserving any other configured libraries), then restart PostgreSQL. The database dump already includes the extension creation statement.

### Verification

Run the following queries in `fitness_club` after import:

```sql
SELECT COUNT(*) FROM information_schema.tables
WHERE table_schema = 'public' AND table_type = 'BASE TABLE';

SELECT COUNT(*) FROM public.payments;
```

Expected results: 15 tables and 1,034 payment records. The original project also included five additional indexes and 78 table privileges across the two group roles.

## Data privacy

This repository is intended for educational use. In the public SQL copy, names, phone numbers, email addresses, gym addresses, and dates of birth have been replaced with demonstration values; names in the JSON snapshot were also replaced. The schema, record counts, relationships and payment amounts were retained. The public copy is not an exact backup of the original database. The SQL files have been inspected statically; this public copy has not been restored on a live server as part of its preparation.

## Authors

- Abildin Daulet
- Bekzhan Bexeiit

Almaty, 2026
