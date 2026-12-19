# SoftPay Receipt Connection Patterns

How to connect SoftPay receipts (public refs) to SoftAgent-style tables without core dependency.

## Principles
- SoftPay owns the actual receipt and settlement.
- External systems store only the public receipt reference (`rcpt_...` or transaction hash).
- Amount is always a decimal-string.
- No SoftPay or SoftAgent core dependency required.

## Connection Points

### 1. On Run
Store in `runs.evidence_refs` as a JSON array of public refs.

```sql
UPDATE runs
SET evidence_refs = coalesce(evidence_refs, '[]'::jsonb) || '["rcpt_abc123"]'::jsonb
WHERE id = 'run_xxx';
```

### 2. On Approval
Store in `approvals.metadata` or a dedicated field if needed.

### 3. On DecisionTrace
Include in `decision_traces.evidence_refs`.

### 4. Optional dedicated table
Use `receipt_refs` if you need to query receipts independently (see SQL example).

## Typical Flow
1. SoftAgent Run reaches execution.
2. SoftPay executes payment and returns `rcpt_xxx`.
3. Run / DecisionTrace stores the public ref.
4. Later verification (e.g. via `x402-evidence-check` or `verification-core`) can use the ref.

## Notes
This pattern keeps SoftPay as the system of record for payments while allowing SoftAgent-style runs to reference the evidence publicly.
