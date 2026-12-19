-- SoftAgent-style cleanup with pg_cron (Aiven Postgres)
-- Independent example.

CREATE EXTENSION IF NOT EXISTS pg_cron;

-- Example: delete run events older than 90 days (adjust table name)
SELECT cron.schedule(
  'cleanup-old-run-events',
  '0 3 * * *',  -- every day at 03:00
  $$DELETE FROM run_events WHERE time < now() - interval '90 days'$$
);

-- Example: delete old agent memory entries
SELECT cron.schedule(
  'cleanup-old-agent-memory',
  '0 4 * * *',
  $$DELETE FROM agent_memory WHERE created_at < now() - interval '180 days'$$
);

-- View scheduled jobs
-- SELECT * FROM cron.job;
