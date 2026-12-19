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

## SoftLedger — Event → Journal → Proof → Reconciled Truth

```text
Financial Event
  → Journal (double-entry, idempotent)
  → Optional Proof Bundle
  → Reconciliation (MATCHED / MISMATCH)
  → Audit export
```

- SoftLedger is a programmable ledger, proof, and reconciliation engine/SDK.
- Separate from PayChain settlement runtime. SoftLedger does not require PayChain.
- Chain is optional (Proof Level). Ledger and reconciliation are required.
- Event ≠ Ledger. Ledger ≠ Proof. Proof ≠ Reconciled Truth.
- SoftLedger records and verifies. It does not execute payments or move funds.

## SoftPG — Agentic Commerce Path

```text
Unstructured Intent
  → OrderCandidate
  → ValidatedOrder (price, capability, policy)
  → PaymentIntent
  → Internal Credit (or later ExecutionPort)
  → Execute → Capture / Cancel → Receipt
```

- SoftPG structures agent actions into authorized, billable commerce events.
- It does not decide "should we buy" with an LLM. It enforces structure, price, limits, and authorization.
- SoftAgent is the primary caller but not required. SoftPG works independently.
- Receipt is a public reference. SoftPG does not own SoftPay execution.

## SoftAgent — Payment Adapter Boundary

```text
Intent → Plan → Policy → Approval
  → Prepare (via PaymentGateway)
  → Execute
  → Verify
  → Capture or Cancel
  → DecisionTrace
```

- SoftAgent owns cognitive / decision execution. It does not own payments.
- It uses a PaymentGateway abstraction. SoftPG is the primary paid-tool path.
- SoftPay and OnPay are optional adapters.
- SoftAgent stores only public IDs and references. No shared databases with SoftPG or SoftPay.
- Timeout or unreachable gateway is treated as unknown outcome, not automatic failure.

## Shared Rules (across Soft*)

- Public API, public IDs, signed webhooks, Idempotency-Key only.
- No shared databases between products.
- Optional adapters, not hard dependencies.
- Evidence is public references. Amount is decimal-string.
- Payment success is not the same as task success.

See also:
- [softblock-product-blurbs.md](./softblock-product-blurbs.md)
- [softblock-hub-alignment.md](./softblock-hub-alignment.md)
