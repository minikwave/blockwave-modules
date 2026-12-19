-- SoftAgent-style audit with pgaudit (Aiven Postgres)
-- Independent example.

CREATE EXTENSION IF NOT EXISTS pgaudit;

-- Enable session-level audit for writes (adjust as needed)
ALTER SYSTEM SET pgaudit.log = 'write, ddl';
SELECT pg_reload_conf();

-- Or per-role / per-database settings via Aiven console or:
-- ALTER DATABASE softagent SET pgaudit.log = 'write';

-- Useful for tracking Approval / Budget / payment-related changes.
-- Logs appear in PostgreSQL logs (viewable in Aiven console).
