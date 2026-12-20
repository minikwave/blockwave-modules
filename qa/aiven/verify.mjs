import { PGlite } from '@electric-sql/pglite';
import { vector } from '@electric-sql/pglite/vector';
import { readFile } from 'node:fs/promises';
import assert from 'node:assert/strict';

const db = new PGlite({extensions:{vector}});
const report = {scripts:[], checks:[], skipped:['server settings','scheduling','hypertable','concurrent index builds']};
const sql = file => readFile(new URL('../../examples/' + file + '.sql',import.meta.url),'utf8');
const one = async (q,client=db) => (await client.query(q)).rows[0];
const checked = label => report.checks.push(label);
async function rejected(statement, code, label) {
  await assert.rejects(db.exec(statement), err=>err.code===code);
  checked(label);
}
const snapshot = async client => one(`
  SELECT r.id, a.id AS approval, x.receipt_id, x.currency, x.amount,
         b.limit_amount::numeric - b.spent_amount::numeric AS available,
         vector_dims(m.embedding) AS dimensions, d.status AS decision,
         (SELECT count(*)::int FROM runs) AS run_count
    FROM runs r JOIN approvals a ON a.run_id=r.id AND a.agent_id=r.agent_id
    JOIN budgets b ON b.agent_id=r.agent_id AND b.currency=a.currency
    JOIN receipt_refs x ON x.run_id=r.id AND x.approval_id=a.id
      AND x.currency=a.currency AND x.amount=a.amount
    JOIN decision_traces d ON d.run_id=r.id AND d.agent_id=r.agent_id
    JOIN agent_memory m ON m.agent_id=r.agent_id
   WHERE b.period='synthetic-period' AND b.limit_amount::numeric >= b.spent_amount::numeric
`,client);
let image;
try {
  report.version = (await one('SELECT version() v')).v;
  for (const path of ['softagent-run','softagent-approval-budget','softpay-receipt-connection',
    'softagent-decisiontrace-embedding','softagent-pgvector']) {
    // These five fixtures are plain CREATE statements. Never feed admin or scheduler scripts to this runner.
    const statements = (await sql(path)).replace(/--[^\n]*/g,'').split(';').map(s=>s.trim()).filter(Boolean);
    for (const statement of statements) {
      assert.match(statement,/^CREATE (TABLE |INDEX |EXTENSION IF NOT EXISTS vector$)/);
      await db.exec(statement.replace('CREATE INDEX CONCURRENTLY','CREATE INDEX'));
    }
    report.scripts.push(path);
  }
  report.extensions = (await db.query(`SELECT name,installed_version FROM pg_available_extensions
    WHERE name IN ('vector','pg_cron','timescaledb','pgaudit') ORDER BY name`)).rows;
  assert.ok(report.extensions.some(r=>r.name==='vector' && r.installed_version));
  checked('extension inventory and vector activation');
  await db.exec(`
    INSERT INTO runs(id,agent_id) VALUES('run_demo','demo');
    INSERT INTO approvals(id,agent_id,run_id,amount,currency)
      VALUES('ref_demo','demo','run_demo','9007199254740993','USDC');
    INSERT INTO budgets(id,agent_id,period,limit_amount,spent_amount,currency)
      VALUES('budget_demo','demo','synthetic-period','9007199254740994','9007199254740993','USDC');
    INSERT INTO receipt_refs(receipt_id,run_id,approval_id,amount,currency)
      VALUES('sample_receipt','run_demo','ref_demo','9007199254740993','USDC');
    INSERT INTO decision_traces(run_id,agent_id,status) VALUES('run_demo','demo','NEEDS_ATTENTION');
    INSERT INTO agent_memory(agent_id,content,embedding)
      VALUES('demo','no order',array_fill(0.1::real,ARRAY[1536])::vector);
  `);
  const before=await snapshot(db);
  assert.equal(before.amount,'9007199254740993');
  assert.equal(String(before.available),'1');
  assert.equal(before.dimensions,1536);
  checked('linked run, pending reference, budget, receipt, trace and vector with exact amount');
  await rejected("INSERT INTO receipt_refs(receipt_id) VALUES('sample_receipt')",'23505','duplicate receipt rejected');
  await rejected("INSERT INTO agent_memory(agent_id,content,embedding) VALUES('x','x','[1,2]')",'22000','invalid dimension rejected');
  for (const [label, patch] of [
    ['different currency',"UPDATE receipt_refs SET currency='other'"],
    ['different amount',"UPDATE receipt_refs SET amount='9007199254740992'"],
    ['budget exceeded',"UPDATE budgets SET spent_amount='9007199254740995'"],
    ['another agent',"UPDATE approvals SET agent_id='different'"],
  ]) {
    await db.exec('BEGIN; '+patch);
    assert.equal(await snapshot(db),undefined);
    await db.exec('ROLLBACK');
    assert.deepEqual(await snapshot(db),before);
    checked('reconciliation query excludes '+label+' and rollback restores rows');
  }

  // One temporary role in embedded memory, with no login or external connection.
  await db.exec('CREATE ROLE evidence_reader NOLOGIN; GRANT USAGE ON SCHEMA public TO evidence_reader; GRANT SELECT ON receipt_refs TO evidence_reader; SET ROLE evidence_reader');
  assert.equal((await one('SELECT receipt_id FROM receipt_refs')).receipt_id,'sample_receipt');
  checked('scoped reader can read receipt references');
  await rejected("UPDATE receipt_refs SET amount='1'",'42501','reader cannot rewrite receipt');
  await rejected('SELECT * FROM budgets','42501','reader cannot read budgets');
  await rejected('CREATE TABLE public.denied(id integer)','42501','reader cannot create tables');
  await db.exec('RESET ROLE');
  await db.exec('BEGIN; ALTER TABLE runs ADD COLUMN shadow_migration integer');
  await rejected("INSERT INTO runs(id,agent_id) VALUES('run_demo','demo')",'23505','injected migration failure');
  await db.exec('ROLLBACK');
  assert.equal((await one("SELECT count(*)::int AS n FROM information_schema.columns WHERE table_name='runs' AND column_name='shadow_migration'")).n,0);
  assert.deepEqual(await snapshot(db),before);
  checked('failed migration rolls back DDL and preserves prior rows');
  image = await db.dumpDataDir();
  report.before = before;
} finally { await db.close(); }

const start = performance.now();
const restored = new PGlite({extensions:{vector},loadDataDir:image});
try {
  report.after = await snapshot(restored);
  report.restoreMs = Math.round(performance.now()-start);
  report.imageBytes = image.size;
  assert.deepEqual(report.after,report.before);
  checked('nonempty snapshot reload into second instance');
  const grants=await one("SELECT has_table_privilege('evidence_reader','receipt_refs','SELECT') AS readable, has_table_privilege('evidence_reader','receipt_refs','UPDATE') AS writable",restored);
  assert.deepEqual(grants,{readable:true,writable:false});
  checked('reader permissions survive restore');
  assert.equal((await one("SELECT count(*)::int n FROM pg_indexes WHERE indexname IN ('decision_traces_embedding_hnsw','agent_memory_embedding_hnsw')",restored)).n,2);
  checked('both vector indexes survive restore');
  console.log(JSON.stringify(report,null,2));
} finally { await restored.close(); }
