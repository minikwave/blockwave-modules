-- SoftAgent-style Run table (Aiven Postgres)
-- Independent sketch. No SoftAgent core dependency.
-- Amount is decimal-string. Evidence is public refs only.

CREATE TABLE runs (
  id              text PRIMARY KEY,          -- e.g. run_xxx
  agent_id        text NOT NULL,
  intent          text,
  status          text NOT NULL,             -- pending / running / completed / failed / needs_attention
  started_at      timestamptz DEFAULT now(),
  finished_at     timestamptz,
  decision_status text,                      -- PASSED / FAILED / NEEDS_ATTENTION
  narrative       text,
  evidence_refs   jsonb,                     -- public refs only
  metadata        jsonb
);

CREATE INDEX runs_agent_id_idx ON runs (agent_id);
CREATE INDEX runs_status_idx ON runs (status);
CREATE INDEX runs_started_at_idx ON runs (started_at);

-- Optional: link to timescaledb events or decision traces
-- Example query: recent runs for an agent
-- SELECT id, status, decision_status, narrative
-- FROM runs
-- WHERE agent_id = 'agent_123'
-- ORDER BY started_at DESC
-- LIMIT 20;
