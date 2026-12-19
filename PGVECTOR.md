# pgvector Optimization (Aiven Postgres)

Recommended practices for SoftAgent-style workloads (agent memory, similarity search).

## Index Choice
- **Default: HNSW** — works on empty tables, handles incremental inserts, higher recall.
- **IVFFlat** — only when data is mostly static and build time / memory is critical.

## HNSW Recommended Start

```sql
CREATE INDEX CONCURRENTLY ON items
USING hnsw (embedding vector_cosine_ops)
WITH (m = 16, ef_construction = 64);
```

### Query-time tuning (most important)
```sql
SET hnsw.ef_search = 100;  -- default 40. Raise for better recall.
```

- `m`: 16–32
- `ef_construction`: 64–200
- Tune `ef_search` first (no rebuild needed).

## IVFFlat (if needed)

```sql
-- Build AFTER loading data
CREATE INDEX ON items
USING ivfflat (embedding vector_cosine_ops)
WITH (lists = 1000);  -- ~ rows/1000 or sqrt(rows)

SET ivfflat.probes = 10;
```

## Additional Tips
- Raise `maintenance_work_mem` before building large indexes.
- For filtered queries: `SET hnsw.iterative_scan = strict_order;`
- Measure recall against exact search.
- Consider `halfvec` to reduce storage.
- Use partial indexes when filtering on a high-cardinality column frequently.

## Aiven Notes
- Enable with `CREATE EXTENSION vector;`
- Manage via PG Studio or SQL.
- Fits within Railway + Aiven only infrastructure.
