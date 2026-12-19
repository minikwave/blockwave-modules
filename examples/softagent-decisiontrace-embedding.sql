-- SoftAgent-style DecisionTrace with optional embedding (Aiven Postgres)
-- Independent example. No SoftAgent core dependency.

CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE decision_traces (
  id            bigserial PRIMARY KEY,
  run_id        text NOT NULL,
  agent_id      text NOT NULL,
  status        text NOT NULL,          -- PASSED / FAILED / NEEDS_ATTENTION
  narrative     text,
  evidence_refs jsonb,                  -- public refs only
  embedding     vector(1536),           -- optional, for semantic search on traces
  created_at    timestamptz DEFAULT now()
);

-- HNSW for semantic search on traces
CREATE INDEX CONCURRENTLY decision_traces_embedding_hnsw
ON decision_traces
USING hnsw (embedding vector_cosine_ops)
WITH (m = 16, ef_construction = 64);

CREATE INDEX decision_traces_run_id_idx ON decision_traces (run_id);
CREATE INDEX decision_traces_agent_id_idx ON decision_traces (agent_id);

-- Example: find similar past decisions
-- SET hnsw.ef_search = 80;
-- SELECT id, narrative, status
-- FROM decision_traces
-- WHERE agent_id = 'agent_123'
-- ORDER BY embedding <=> '[0.1,0.2,...]'
-- LIMIT 5;
