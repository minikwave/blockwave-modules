# Examples

## softagent-pgvector.sql
Minimal schema for agent memory using pgvector on Aiven Postgres.

## softagent-timescale-pgvector.sql
Run events as a TimescaleDB hypertable, with optional pgvector embedding.

## softagent-pg-cron.sql
Scheduled cleanup of old run events and agent memory using pg_cron.

## softagent-decisiontrace-embedding.sql
DecisionTrace table with optional pgvector embedding for semantic search on past decisions.

## softagent-pgaudit.sql
Basic pgaudit setup for write/DDL auditing on SoftAgent-style tables.

## softagent-approval-budget.sql
Approval and Budget table sketches. Amount stored as decimal-string.

## softagent-run.sql
Run table sketch with status, decision, and public evidence refs.

All examples are independent of SoftAgent core and follow Railway + Aiven only.
