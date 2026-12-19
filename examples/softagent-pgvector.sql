-- SoftAgent-style agent memory with pgvector (Aiven Postgres)
-- Independent example. No SoftAgent core dependency.

CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE agent_memory (
  id            bigserial PRIMARY KEY,
  agent_id      text NOT NULL,
  content       text NOT NULL,
  embedding     vector(1536),          -- adjust dimension to your model
  metadata      jsonb,
  created_at    timestamptz DEFAULT now()
);

-- Recommended HNSW index
CREATE INDEX CONCURRENTLY agent_memory_embedding_hnsw
ON agent_memory
USING hnsw (embedding vector_cosine_ops)
WITH (m = 16, ef_construction = 64);

-- Optional: filter by agent
CREATE INDEX agent_memory_agent_id_idx ON agent_memory (agent_id);

-- Example query (set ef_search at query time)
-- SET hnsw.ef_search = 100;
-- SELECT id, content, embedding <=> '[0.1,0.2,...]' AS distance
-- FROM agent_memory
-- WHERE agent_id = 'agent_123'
-- ORDER BY embedding <=> '[0.1,0.2,...]'
-- LIMIT 5;
