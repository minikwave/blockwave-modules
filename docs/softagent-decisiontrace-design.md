# SoftAgent DecisionTrace Design

Independent sketch for recording verification decisions.

## Purpose
Store the outcome of the Verify step so agents and humans can later understand why a run passed, failed, or needs attention.

## Core Fields
- `run_id` / `agent_id`
- `status`: PASSED / FAILED / NEEDS_ATTENTION
- `narrative`: short human-readable explanation
- `evidence_refs`: public refs only (rcpt_, tx hash, etc.)
- `embedding` (optional): for semantic search over past decisions

## UX Notes
- `narrative` should be written for humans first (clear, specific, no jargon).
- Status values are stable and limited so UIs can map them to simple badges.
- Evidence refs stay public so external tools can re-verify without SoftAgent access.

## Example Query (semantic)
```sql
SET hnsw.ef_search = 80;
SELECT narrative, status
FROM decision_traces
WHERE agent_id = 'agent_123'
ORDER BY embedding <=> '[...]' 
LIMIT 5;
```

See also: [examples/softagent-decisiontrace-embedding.sql](../examples/softagent-decisiontrace-embedding.sql)
