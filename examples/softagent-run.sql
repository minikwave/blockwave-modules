-- SoftAgent-style Run table (detailed sketch)
-- Aiven Postgres. Independent of SoftAgent core.
-- Amount is decimal-string. Evidence is public refs only.

CREATE TABLE runs (
  id                text PRIMARY KEY,           -- e.g. run_xxx
  agent_id          text NOT NULL,
  parent_run_id     text,                       -- for nested / recovery runs
  intent            text,                       -- original user/agent intent
  plan_summary      text,                       -- high-level plan description
  status            text NOT NULL DEFAULT 'pending',
                                                -- pending / planning / awaiting_approval / executing / verifying / completed / failed / needs_attention / recovering
  approval_id       text,                       -- link to approvals table (public ref style)
  started_at        timestamptz DEFAULT now(),
  finished_at       timestamptz,
  decision_status   text,                       -- PASSED / FAILED / NEEDS_ATTENTION
  narrative         text,                       -- human-readable decision explanation
  evidence_refs     jsonb,                      -- array of public refs only (rcpt_, tx hash, etc.)
  error_code        text,
  error_message     text,
  metadata          jsonb,                      -- flexible additional context
  created_at        timestamptz DEFAULT now(),
  updated_at        timestamptz DEFAULT now()
);

-- Indexes
CREATE INDEX runs_agent_id_idx ON runs (agent_id);
CREATE INDEX runs_status_idx ON runs (status);
CREATE INDEX runs_started_at_idx ON runs (started_at DESC);
CREATE INDEX runs_parent_run_id_idx ON runs (parent_run_id) WHERE parent_run_id IS NOT NULL;
CREATE INDEX runs_decision_status_idx ON runs (decision_status) WHERE decision_status IS NOT NULL;

-- Optional trigger for updated_at (if desired)
-- CREATE OR REPLACE FUNCTION update_updated_at() ...

-- Example queries
-- Recent runs for an agent
-- SELECT id, status, decision_status, narrative, started_at
-- FROM runs
-- WHERE agent_id = 'agent_123'
-- ORDER BY started_at DESC
-- LIMIT 20;

-- Runs needing attention
-- SELECT * FROM runs WHERE status = 'needs_attention' OR decision_status = 'NEEDS_ATTENTION';
