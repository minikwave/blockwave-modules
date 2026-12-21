# PostgreSQL examples · isolated verification

Run in this directory on Node 22 with `npm ci --ignore-scripts`, `npm test` and `npm run bench`. The two scripts start fresh in-memory PostgreSQL instances using the pinned PGlite package. They take no connection string and never open a remote database.

## What the checks cover

- Read the Run, Approval/Budget, receipt reference, DecisionTrace and memory examples. Replace only concurrent index creation with ordinary index creation for the embedded engine. This does not exercise online builds.
- Exercise synthetic exact decimal amounts above the safe JavaScript integer range, duplicated references, wrong vector dimensions and excluded reconciliation rows. Currency, agent, amount and remaining-budget checks belong to this example query. They are not new constraints on the underlying tables.
- Verify a temporary no-login reader can read receipt references but cannot edit them, inspect budgets or create tables.
- Inject a failed change, check rollback of added columns and reload the nonempty database image into a second instance. Check row relationships, grants and both vector indexes.
- Inventory extension availability. The isolated suite never runs administrator settings, extensions for scheduling or auditing, or a retention job.

## Benchmark interpretation

The benchmark builds 1,000 synthetic 1,536-dimensional vectors and 24 independent query vectors using a fixed random seed. It computes exact top ten neighbors before installing an approximate index. Two parameter choices per index report recall against those lists, observed p50/p95 query latency, build time, reindex time and physical index size. It checks the query plan and verifies rows remain searchable after reindexing. RSS samples are process observations. They do not isolate PostgreSQL memory or capture every peak. Index training, caching and platform load can affect repeated runs.

## Before a managed pilot

Use an approved isolated target to confirm the actual extension catalog, provisioning permissions and data-retention policy. Check grants, online index builds and restore behavior under real concurrent usage. Keep pg_cron, pgaudit and TimescaleDB operations separate until the target capabilities are known. A local image restore does not validate a managed backup. Use representative workload data before selecting index parameters.

## Native PostgreSQL in Railway QA

The optional shell suite uses PostgreSQL 18 with pgvector in a disposable cluster. Use a trusted checkout, an unprivileged postgres OS account and a clean environment on an isolated Railway QA container. The binaries must already be installed. The suite uses a private Unix socket and rejects TCP connections. It accepts no existing database connection parameters.

```sh
env -i PATH=/usr/lib/postgresql/18/bin:/usr/bin:/bin bash qa/aiven/railway-postgres.sh
```

Run the five example files unchanged, then check concurrent HNSW and IVFFlat builds and rebuilds. Exercise restricted reader permissions and transactional DDL rollback with synthetic data. Dump the resulting database and restore the archive into another database in the disposable cluster. Verify pending status, exact integer amounts, grants and all three vector indexes after restore. The process stops its temporary server and removes its working directory on exit.

The suite uses 32 memory vectors for functional checks. Use the separate benchmark for recall and latency measurements. Extension inventory and privileges on a managed Aiven instance can differ. The script leaves scheduling, audit configuration and managed databases alone.
