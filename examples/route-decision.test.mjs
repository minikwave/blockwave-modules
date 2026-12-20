import { readFileSync } from 'node:fs';
import { test } from 'node:test';
import assert from 'node:assert/strict';

const sample = JSON.parse(readFileSync(new URL('./route-decision.json', import.meta.url), 'utf8'));

// This fixture uses fixed synthetic integer units and has no execution adapter.
function compare(routes, deadline) {
  const eligible = routes.filter(r => r.estimatedMinutes <= deadline)
    .sort((a, b) => a.feeUnits - b.feeUnits || a.estimatedMinutes - b.estimatedMinutes);
  const selected = eligible[0]?.id ?? null;
  return {
    selected,
    reason: !eligible.length ? 'NO_ELIGIBLE_ROUTE'
      : eligible.length === 1 ? 'ONLY_ROUTE_WITHIN_DEADLINE' : 'LOWEST_FEE_THEN_TIME',
    alternatives: routes.filter(r => r.id !== selected).map(r => ({
      id: r.id,
      reason: r.estimatedMinutes > deadline ? 'EXCEEDS_DEADLINE' : 'LOWER_RANK'
    })),
    requiresQuoteRevalidation: true
  };
}

test('the published decision preserves the cheaper excluded alternative and its reason', () => {
  assert.equal(sample.example, 'synthetic');
  assert.deepEqual(compare(sample.candidates, sample.deadlineMinutes), sample.decision);
});
test('the deadline includes the boundary and permits a cheaper route', () => {
  assert.equal(compare(sample.candidates, 8).selected, 'B');
});
test('a deadline that excludes both routes produces no selection', () => {
  const plan = compare(sample.candidates, 1);
  assert.equal(plan.selected, null);
  assert.equal(plan.reason, 'NO_ELIGIBLE_ROUTE');
});
test('equal fees favor the faster eligible route', () => {
  const equal = sample.candidates.map(r => ({...r, feeUnits: 1})).reverse();
  assert.equal(compare(equal, 10).selected, 'A');
});

