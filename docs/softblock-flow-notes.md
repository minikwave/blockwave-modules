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

[IEUM](ieum-softmint-case.md) illustrates the SoftMint workflow through a collaboration case.

## SoftRouter — Route Decision → Handoff

[Compare two candidate routes and inspect a late response](operator-worked-examples.md).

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

## SoftPay — Payment Execution Lifecycle

```text
Approved Intent
  → Prepare
  → Authorize
  → Execute / Submit
  → Observe / Confirm
  → Succeeded | Failed | Indeterminate
  → Recover / Refund / Reconcile
```

- SoftPay is a multi-rail payment execution runtime.
- It normalizes approved intents and executes them across fiat, PSP, wallet, and programmable rails.
- Timeout is **Indeterminate**, not Failed. Status is looked up before any retry.
- SoftPay does not own commerce orders (OnPay), agent decisions (SoftAgent), agent billing (SoftPG), wallet/signing (NEXPORT), or settlement evidence (SoftLedger).
- Amount is decimal-string. External system IDs are references only.

## NEXPORT — Wallet & Account Infrastructure

```text
Principal (Human / App / Agent)
  → Wallet / Smart Account + Signer
  → FundingIntent → Balance Account
  → Session Key / Policy / Paymaster
  → Transaction / UserOp
  → Operational Ledger → Recovery
```

- NEXPORT is a wallet and account infrastructure platform (currently sandbox / PoC).
- It handles account creation, signing, funding, balance, and operational ledger.
- It does not decide what to buy (SoftAgent), authorize agent spend (SoftPG), process merchant payments (OnPay), or produce settlement proof (SoftLedger).
- Can be used independently of SoftAgent or SoftPay.
- Production custodial WaaS is not claimed yet.

## Stamana — Reserve & Portion Allocation

```text
Reserve Inventory
  → Explicit selected portion (never full inventory by default)
  → Policy bound (may reduce, never silently increase)
  → Paper plan / dry-run
  → Evidence / reconciliation
```

- Stamana is a stablecoin reserve and treasury operations engine.
- Only an explicitly selected, policy-bounded portion may be allocated. The rest stays idle.
- Live fund movement defaults off.
- Chaum is the institutional portal powered by Stamana.
- Missing selection amount fails closed (does not default to full inventory).

## Shared Rules (across Soft*)

- Public API, public IDs, signed webhooks, Idempotency-Key only.
- No shared databases between products.
- Optional adapters, not hard dependencies.
- Evidence is public references. Amount is decimal-string.
- Payment success is not the same as task success.
- Timeout / unknown outcome is not the same as failure.

See also:
- [softblock-product-blurbs.md](./softblock-product-blurbs.md)
- [softblock-hub-alignment.md](./softblock-hub-alignment.md)
