-- SoftAgent-style run events with timescaledb + optional pgvector
-- Aiven Postgres. Independent example.

CREATE EXTENSION IF NOT EXISTS timescaledb;
CREATE EXTENSION IF NOT EXISTS vector;

-- Hypertable for run events
CREATE TABLE run_events (
  time          timestamptz NOT NULL,
  run_id        text NOT NULL,
  agent_id      text NOT NULL,
  event_type    text NOT NULL,
  payload       jsonb,
  embedding     vector(1536)   -- optional, for semantic search on events
);

SELECT create_hypertable('run_events', 'time');

-- Optional HNSW on embedding (if used)
CREATE INDEX CONCURRENTLY run_events_embedding_hnsw
ON run_events
USING hnsw (embedding vector_cosine_ops)
WITH (m = 16, ef_construction = 64);

-- Time-based index is automatic with hypertable
-- Example query: recent events for an agent
-- SELECT * FROM run_events
-- WHERE agent_id = 'agent_123'
--   AND time > now() - interval '1 day'
-- ORDER BY time DESC
-- LIMIT 100;
