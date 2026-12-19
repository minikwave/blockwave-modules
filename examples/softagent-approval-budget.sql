-- SoftAgent-style Approval and Budget tables (detailed sketch)
-- Aiven Postgres. Independent of SoftAgent core.
-- Amount is always decimal-string. Evidence is public refs only.

CREATE TABLE approvals (
  id              text PRIMARY KEY,           -- e.g. appr_xxx
  agent_id        text NOT NULL,
  run_id          text,                       -- link to runs table
  amount          text NOT NULL,              -- decimal-string
  currency        text NOT NULL,
  status          text NOT NULL DEFAULT 'pending',
                                              -- pending / approved / rejected / expired / cancelled
  requested_by    text,                       -- agent or system identifier
  decided_by      text,                       -- human or policy identifier
  reason          text,                       -- approval / rejection reason
  policy_refs     jsonb,                      -- public refs to policies applied
  expires_at      timestamptz,
  created_at      timestamptz DEFAULT now(),
  decided_at      timestamptz,
  metadata        jsonb
);

CREATE TABLE budgets (
  id              text PRIMARY KEY,           -- e.g. bgt_xxx
  agent_id        text NOT NULL,
  period          text NOT NULL,              -- e.g. '2026-12' or 'daily'
  limit_amount    text NOT NULL,              -- decimal-string
  spent_amount    text NOT NULL DEFAULT '0',
  currency        text NOT NULL,
  updated_at      timestamptz DEFAULT now(),
  metadata        jsonb
);

-- Indexes
CREATE INDEX approvals_agent_id_idx ON approvals (agent_id);
CREATE INDEX approvals_run_id_idx ON approvals (run_id);
CREATE INDEX approvals_status_idx ON approvals (status);
CREATE INDEX approvals_expires_at_idx ON approvals (expires_at) WHERE status = 'pending';
CREATE INDEX budgets_agent_id_period_idx ON budgets (agent_id, period);

-- Example: pending approvals for an agent
-- SELECT * FROM approvals
-- WHERE agent_id = 'agent_123' AND status = 'pending'
-- ORDER BY created_at DESC;

-- Example: remaining budget
-- SELECT limit_amount::numeric - spent_amount::numeric AS remaining
-- FROM budgets
-- WHERE agent_id = 'agent_123' AND period = '2026-12';
