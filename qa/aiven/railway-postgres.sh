#!/usr/bin/env bash
# Start a disposable, socket-only PostgreSQL in a Railway QA container.
# Requires PostgreSQL 18, pgvector and the unprivileged postgres OS account.
set -euo pipefail
umask 077
[[ "$(id -un)" == postgres ]] || { echo 'Run under the unprivileged postgres OS account.' >&2; exit 1; }
[[ -z "$(env | cut -d= -f1 | grep '^PG' || true)" ]] || { echo 'Start with a clean environment.' >&2; exit 1; }
root=$(cd "$(dirname "$0")/../.." && pwd -P)
cd /tmp
work=$(mktemp -d /tmp/railway-pg-qa.XXXXXXXX)
cleanup() {
  if [[ -e "$work/db/postmaster.pid" ]]; then
    pg_ctl -D "$work/db" -m immediate -w -t 10 stop >/dev/null || return 1
  fi
  [[ "$work" =~ ^/tmp/railway-pg-qa\.[a-zA-Z0-9]{8}$ && -O "$work" && ! -L "$work" ]] || return 1
  rm -rf -- "$work"
  echo 'CLEANUP completed'
}
trap cleanup EXIT
trap 'exit 1' INT HUP TERM
initdb --no-sync --wal-segsize=1 --auth-local=peer --auth-host=reject --locale=C -E UTF8 -D "$work/db" >/dev/null
export PGHOST="$work" PGPORT=55441 PGUSER=postgres PGCONNECT_TIMEOUT=3
options="-F -c listen_addresses='' -k $work -p $PGPORT -c max_connections=8 -c shared_buffers=4MB"
options+=" -c wal_level=minimal -c max_wal_senders=0 -c max_wal_size=32MB -c min_wal_size=2MB"
options+=" -c maintenance_work_mem=8MB -c max_parallel_workers=0 -c autovacuum=off"
pg_ctl -w -t 12 -D "$work/db" -l "$work/qa.log" -o "$options" start >/dev/null
query() { psql -X -w -qAt -v ON_ERROR_STOP=1 -d "$@"; }
[[ "$(query postgres -c 'SHOW data_directory')" == "$work/db" ]]
[[ -z "$(query postgres -c 'SHOW listen_addresses')" ]]
query postgres -c "SELECT 'POSTGRES '||current_setting('server_version')"
query postgres -c "SELECT 'AVAILABLE '||name||' '||default_version FROM pg_available_extensions
  WHERE name IN ('vector','pg_cron','timescaledb','pgaudit') ORDER BY name"
createdb -w synthetic
for name in softagent-run softagent-approval-budget softpay-receipt-connection softagent-decisiontrace-embedding softagent-pgvector; do
  query synthetic -f "$root/examples/$name.sql"
  echo "APPLIED $name"
done
query synthetic <<'SQL'
SET statement_timeout = '10s';
INSERT INTO runs (id, agent_id) VALUES ('run_demo','demo');
INSERT INTO approvals (id, agent_id, run_id, amount, currency)
  VALUES ('ref_demo','demo','run_demo','9007199254740993','USDC');
INSERT INTO budgets (id, agent_id, period, limit_amount, spent_amount, currency)
  VALUES ('budget_demo','demo','period','9007199254740994','9007199254740993','USDC');
INSERT INTO receipt_refs (receipt_id, run_id, approval_id, amount, currency)
  VALUES ('receipt_demo','run_demo','ref_demo','9007199254740993','USDC');
INSERT INTO decision_traces (run_id, agent_id, status, embedding)
  VALUES ('run_demo','demo','NEEDS_ATTENTION',array_fill(0.2::real,ARRAY[1536])::vector);
INSERT INTO agent_memory (agent_id,content,embedding)
  SELECT 'demo','sample-'||i,ARRAY(SELECT sin(i+j)::real FROM generate_series(1,1536) j)::vector
  FROM generate_series(1,32) i;
CREATE INDEX CONCURRENTLY qa_ivfflat ON agent_memory USING ivfflat(embedding vector_cosine_ops) WITH (lists=2);
REINDEX INDEX CONCURRENTLY qa_ivfflat;
REINDEX INDEX CONCURRENTLY agent_memory_embedding_hnsw;
REINDEX INDEX CONCURRENTLY decision_traces_embedding_hnsw;
SELECT 'REINDEX concurrently completed';
CREATE ROLE qa_reader NOLOGIN;
GRANT USAGE ON SCHEMA public TO qa_reader;
GRANT SELECT ON receipt_refs TO qa_reader;
SET ROLE qa_reader;
DO $$
BEGIN
  IF (SELECT count(*) FROM receipt_refs) <> 1 THEN RAISE EXCEPTION 'cannot read receipts'; END IF;
  BEGIN UPDATE receipt_refs SET amount = '0'; RAISE EXCEPTION 'receipt write allowed';
  EXCEPTION WHEN insufficient_privilege THEN NULL; END;
  BEGIN PERFORM 1 FROM budgets; RAISE EXCEPTION 'budget read allowed';
  EXCEPTION WHEN insufficient_privilege THEN NULL; END;
  BEGIN CREATE TABLE public.forbidden(id int); RAISE EXCEPTION 'DDL allowed';
  EXCEPTION WHEN insufficient_privilege THEN NULL; END;
END $$;
RESET ROLE;
SELECT 'PRIVILEGES read receipts only, three denials';
DO $$
BEGIN
  BEGIN
    ALTER TABLE runs ADD COLUMN shadow_migration integer;
    INSERT INTO runs (id,agent_id) VALUES ('run_demo','demo');
    RAISE EXCEPTION 'duplicate accepted';
  EXCEPTION WHEN unique_violation THEN NULL; END;
  IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='runs' AND column_name='shadow_migration')
    THEN RAISE EXCEPTION 'rollback failed'; END IF;
END $$;
SELECT 'ROLLBACK migration preserved';
SQL
snapshot() {
  query "$1" <<'SQL'
SELECT r.id, a.status, x.amount, b.limit_amount::numeric-b.spent_amount::numeric,
       d.status, vector_dims(d.embedding),
       (SELECT count(*) FROM agent_memory WHERE vector_dims(embedding)=1536),
       (SELECT count(*) FROM pg_index WHERE indisvalid AND indisready
           AND indexrelid IN ('agent_memory_embedding_hnsw'::regclass,
                              'decision_traces_embedding_hnsw'::regclass,'qa_ivfflat'::regclass)),
       has_table_privilege('qa_reader','receipt_refs','SELECT'),
       has_table_privilege('qa_reader','receipt_refs','UPDATE'),
       has_table_privilege('qa_reader','budgets','SELECT')
FROM runs r JOIN approvals a ON a.run_id=r.id AND a.agent_id=r.agent_id
JOIN budgets b ON b.agent_id=r.agent_id AND b.currency=a.currency
JOIN receipt_refs x ON x.run_id=r.id AND x.approval_id=a.id AND x.currency=a.currency AND x.amount=a.amount
JOIN decision_traces d ON d.agent_id=r.agent_id AND d.run_id=r.id;
SQL
}
expected='run_demo|pending|9007199254740993|1|NEEDS_ATTENTION|1536|32|3|t|f|f'
[[ "$(snapshot synthetic)" == "$expected" ]]
pg_dump -w -Fc -d synthetic -f "$work/synthetic.dump"
createdb -w recovered
pg_restore -w --exit-on-error -d recovered "$work/synthetic.dump"
[[ "$(snapshot recovered)" == "$expected" ]]
echo "RESTORE validated $(wc -c <"$work/synthetic.dump") bytes"
echo 'PASS synthetic and recovered database snapshots'
