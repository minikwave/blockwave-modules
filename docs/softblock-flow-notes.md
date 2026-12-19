# SoftBlock Flow & Boundary Notes (Public)

High-level notes derived from private product definitions and design docs.  
These do not include implementation details or private code.

## SoftMint — Workflow vs Financial State

- Workflow runtime **orchestrates** and **observes**.  
  It is **not** the financial source of truth.
- Canonical financial state lives in MoneyOperation, Ledger, Settlement, Reserve, etc.
- If a workflow step needs to change money state, it calls the money domain service.  
  The money write remains authoritative.
- Workflow may wait (approval, event, timer).  
  Repair creates a new attempt; it does not mutate past immutable results.
- EvidenceGraph may reference workflow steps but never replaces the ledger.

**IEUM** remains a separate collaboration / application case that can consume SoftMint capabilities.

## SoftRouter — Route Decision → Handoff

Pipeline (high level):

```text
FinancialIntent
  → Candidate Routes
  → Hard / Soft Constraints + Scoring
  → RouteDecision (best + alternatives + reason + cost/time)
  → RouteExecutionPlan
  → Handoff to executor (SoftPay, OnPay, NEXPORT, or external)
```

- SoftRouter **plans and revalidates**.  
  It does **not** broadcast, sign, or hold keys.
- Execution and settlement stay with the chosen executor.
- Single-currency / single-rail cases often do not need SoftRouter.

## OnPay — Standalone Merchant Path

```text
Merchant → Payment Request → Hosted Checkout / Link / QR
  → Provider Selection → Authorize / Capture
  → Webhook / Status → Refund? → Settlement → Reconciliation
```

- OnPay owns payment execution and merchant operations (ledger, settlement, reconciliation, payout).
- SoftPay, SoftPG, and SoftAgent are **optional**.  
  Merchant payments can complete with OnPay alone.
- UNKNOWN (timeout, possible submission) does not automatically failover to another provider.

## Shared Rules (across Soft*)

- Public API, public IDs, signed webhooks, Idempotency-Key only.
- No shared databases between products.
- Optional adapters, not hard dependencies.
- Evidence is public references. Amount is decimal-string.
- Payment success is not the same as task success.

See also:
- [softblock-product-blurbs.md](./softblock-product-blurbs.md)
- [softblock-hub-alignment.md](./softblock-hub-alignment.md)
