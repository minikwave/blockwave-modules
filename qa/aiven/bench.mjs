// Local PGlite only. Evaluate held-out queries against a pre-index exact reference.
import { PGlite } from '@electric-sql/pglite';
import { vector } from '@electric-sql/pglite/vector';
import { strict as assert } from 'node:assert';

const db = new PGlite({extensions:{vector}});
const count = 1000, dims = 1536, queries = 24, k = 10;
const rows = async (q,p) => (await db.query(q,p)).rows;
const elapsed = start => Math.round((performance.now()-start)*100)/100;
const rss = () => process.memoryUsage.rss();
const report = {count,dims,queries,k,measurements:[]};
try {
  await db.exec(`CREATE EXTENSION vector;
    CREATE TABLE points (id integer PRIMARY KEY, embedding vector(${dims}));
    SET max_parallel_maintenance_workers = 0;
    SELECT setseed(0.413);
    INSERT INTO points SELECT i, ARRAY(SELECT (random()-0.5+i*0)::real
      FROM generate_series(1,${dims}))::vector FROM generate_series(1,${count}) i;
    ANALYZE points;`);
  const heldOut = await rows(`SELECT ARRAY(SELECT (random()-0.5+i*0)::real
    FROM generate_series(1,${dims}))::vector::text AS q FROM generate_series(1,${queries}) i`);
  const sql = 'SELECT id FROM points ORDER BY embedding <=> $1::vector LIMIT ' + k;
  const search = async q => (await rows(sql,[q])).map(r=>r.id);
  const exact = [];
  for(const {q} of heldOut) exact.push(await search(q));
  assert.equal(new Set(heldOut.map(t=>t.q)).size,queries);

  for (const [method,settings] of [['hnsw','m=16,ef_construction=64'],['ivfflat','lists=20']]) {
    const rssBefore = rss();
    let rssObservedMax = rssBefore;
    const sample = () => { rssObservedMax = Math.max(rssObservedMax, rss()); };
    const start = performance.now();
    await db.exec(`CREATE INDEX points_ann ON points USING ${method} (embedding vector_cosine_ops) WITH (${settings})`);
    const buildMs = elapsed(start);
    sample();
    const indexBytes = Number((await rows("SELECT pg_relation_size('points_ann') AS bytes"))[0].bytes);
    await db.exec('SET enable_seqscan=off');
    const settingsList = method === 'hnsw' ? ['hnsw.ef_search=40','hnsw.ef_search=100']
      : ['ivfflat.probes=5','ivfflat.probes=15'];
    const trials = [];
    for(const option of settingsList) {
      await db.exec('SET '+option);
      const plan = JSON.stringify(await rows('EXPLAIN '+sql,[heldOut[0].q]));
      assert.match(plan,/points_ann/);
      await search(heldOut[0].q);
      const latencies = [];
      let hits=0;
      for(const [i, {q}] of heldOut.entries()) {
        const before = performance.now();
        const result = await search(q);
        latencies.push(elapsed(before));
        assert.equal(new Set(result).size,k);
        hits += result.filter(id=>exact[i].includes(id)).length;
        sample();
      }
      latencies.sort((a,b)=>a-b);
      const percentile = p => latencies[Math.ceil(latencies.length*p)-1];
      trials.push({option,hits,recallAt10:hits/(queries*k),p50ms:percentile(.5),p95ms:percentile(.95)});
    }
    const before = performance.now();
    await db.exec('REINDEX INDEX points_ann');
    const reindexMs = elapsed(before);
    sample();
    assert.equal((await search(heldOut[0].q)).length,k);
    assert.equal(Number((await rows('SELECT count(*) AS n FROM points'))[0].n),count);
    report.measurements.push({method,settings,buildMs,indexBytes,reindexMs,rssBefore,rssObservedMax,trials});
    await db.exec('DROP INDEX points_ann; RESET enable_seqscan');
  }
  console.log(JSON.stringify(report,null,2));
} finally { await db.close(); }
