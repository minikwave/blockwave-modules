-- SoftPay receipt connection patterns (public refs only)
-- Independent of SoftPay / SoftAgent core.
-- Amount is decimal-string. Evidence is public refs only.

-- Example: store receipt ref on a Run
-- UPDATE runs
-- SET evidence_refs = evidence_refs || '["rcpt_abc123"]'::jsonb
-- WHERE id = 'run_xxx';

-- Example: store receipt ref on an Approval (if payment was pre-approved)
-- UPDATE approvals
-- SET metadata = jsonb_set(coalesce(metadata, '{}'), '{receipt_ref}', '"rcpt_abc123"')
-- WHERE id = 'appr_xxx';

-- Example: DecisionTrace with receipt ref
-- INSERT INTO decision_traces (run_id, agent_id, status, narrative, evidence_refs)
-- VALUES (
--   'run_xxx',
--   'agent_123',
--   'PASSED',
--   'Payment settled via SoftPay',
--   '["rcpt_abc123"]'::jsonb
-- );

-- Minimal receipt reference table (optional, if you want to index receipts separately)
CREATE TABLE receipt_refs (
  receipt_id    text PRIMARY KEY,          -- e.g. rcpt_xxx or tx hash
  run_id        text,
  approval_id   text,
  amount        text,                      -- decimal-string
  currency      text,
  network       text,                      -- e.g. eip155:8453
  created_at    timestamptz DEFAULT now()
);

CREATE INDEX receipt_refs_run_id_idx ON receipt_refs (run_id);
CREATE INDEX receipt_refs_approval_id_idx ON receipt_refs (approval_id);
