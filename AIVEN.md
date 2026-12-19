# Aiven Usage Notes

Only Railway (apps) + Aiven (data) are used.

## Aiven for PostgreSQL
Primary durable store for SoftAgent (Approval, Run, Budget, DecisionTrace).

### Useful extensions
| Extension | Use case |
|-----------|----------|
| pgvector / pgvectorscale | Agent memory, similarity search |
| timescaledb | Run events, metrics, time-series |
| pg_trgm / rum | Text search on DecisionTrace |
| pgaudit | Compliance / audit logging |
| pg_cron | Scheduled jobs (reconciliation, cleanup) |
| pg_partman | Partition large event tables |
| pgcrypto | Encryption / hashing |
| postgres_fdw | Cross-database queries |

Install with `CREATE EXTENSION name CASCADE;` or via PG Studio.

## Other Aiven services (optional expansion)
- **Apache Kafka** — event streaming, outbox, RunEvent fan-out
- **ClickHouse** — analytics on payment / run logs
- **OpenSearch** — search and log aggregation
- **Valkey** — cache / session store

All can be connected within the same Aiven project and used from Railway services.

## Principles
- SoftAgent durable stores stay on Aiven Postgres.
- Open-source verification tools remain dependency-free where possible.
- No other cloud providers assumed.
