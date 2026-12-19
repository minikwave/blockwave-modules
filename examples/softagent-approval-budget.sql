-- SoftAgent-style Approval and Budget tables (Aiven Postgres)
-- Independent sketch. No SoftAgent core dependency.
-- Amount is always stored as decimal string or numeric.

CREATE TABLE approvals (
  id            text PRIMARY KEY,          -- e.g. appr_xxx
  agent_id      text NOT NULL,
  run_id        text,
  amount        text NOT NULL,             -- decimal-string
  currency      text NOT NULL,
  status        text NOT NULL,             -- pending / approved / rejected / expired
  reason        text,
  created_at    timestamptz DEFAULT now(),
  decided_at    timestamptz
);

CREATE TABLE budgets (
  id            text PRIMARY KEY,          -- e.g. bgt_xxx
  agent_id      text NOT NULL,
  period        text NOT NULL,             -- e.g. '2026-12' or 'daily'
  limit_amount  text NOT NULL,             -- decimal-string
  spent_amount  text NOT NULL DEFAULT '0',
  currency      text NOT NULL,
  updated_at    timestamptz DEFAULT now()
);

CREATE INDEX approvals_agent_id_idx ON approvals (agent_id);
CREATE INDEX approvals_status_idx ON approvals (status);
CREATE INDEX budgets_agent_id_idx ON budgets (agent_id);

-- Example: check remaining budget
-- SELECT limit_amount::numeric - spent_amount::numeric AS remaining
-- FROM budgets
-- WHERE agent_id = 'agent_123' AND period = '2026-12';
