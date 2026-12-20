# SoftBlock Product Blurbs (Public)

Accurate short descriptions aligned with private product definitions.  
These do not replace core implementations. Public tools remain independent.

## SoftAgent
Agentic Financial Execution Runtime.  
Turns delegated intent into policy-controlled, verified actions and records a DecisionTrace.  
Flow: Intent → Plan → Policy → Approval → Execute → Verify → DecisionTrace.  
Not a wallet, payment processor, or settlement system. Soft* products are optional adapters.

## SoftPG
Agentic Commerce & Billing Gateway.  
Turns agent actions into authorized, billable, auditable commerce events.  
Structures orders, authorizes spend, and produces receipts.  
Not a PG/PSP and not SoftPay. Connects via public API and public IDs only.

## SoftPay
Multi-Rail Payment Execution Runtime.  
Takes an approved payment intent and executes, observes, recovers, refunds, and reconciles it.  
Does not replace SoftPG (billing), SoftLedger (evidence), SoftRouter (routing), or OnPay (acceptance).

## SoftMint
Digital Money Operations Control Plane.  
Handles issuance/redemption requests, reserve and collateral operations, approvals, and reconciliation.  
Not an issuer, custodian, or settlement-finality oracle.  
[IEUM](ieum-softmint-case.md) is a collaboration case illustrating the SoftMint issuance and redemption workflow.

## SoftLedger
Programmable Ledger · Proof · Reconciliation Engine / SDK.  
Turns payment, settlement, issuance, and agent-spend events into auditable journal state, verifiable proof, and reconcilable truth.  
Separate from PayChain settlement runtime. SoftLedger does not require PayChain.  
Chain-optional. Embeddable via SDK.

## SoftRouter
Financial Routing & Orchestration Engine.  
Computes the optimal asset, chain, venue, conversion, and settlement path for a financial intent.  
Produces a Route Decision and Execution Plan.  
Does **not** broadcast or sign transactions. Execution is handed off to SoftPay, OnPay, NEXPORT, or another executor.

## NEXPORT
Wallet & Account Infrastructure (currently sandbox / PoC).  
Account operations, device approval, limits, and operational ledger.  
Not a production custodial WaaS, not a PG, and not a settlement ledger.  
Can be used independently of SoftAgent or SoftPay.

## SoftField
Scenario-to-deployment workspace.  
Models a situation, simulates it, and writes an adoption blueprint.  
Includes offline entitlement / field redemption scenarios.  
Composes other Soft* products via adapters. Does not copy their codebases.

## SoftAsset
Tokenized Asset / Securities Control Plane.  
Handles instrument and ownership state.  
Includes institutional ops UI (PIUM) and a proof layer.  
Not a production regulated securities system. Pilot / sandbox oriented.

## SoftPoint
Programmable Credit Engine.  
Tracks credit flows with ledger, receipts, policy, and audit.  
Includes consumer dApp and operator console.  
Independent product.

## SoftArchive
Sealed records and evidence package infrastructure.  
Archives important records, seals them, and creates evidence packages for external verification.  
Supports offline verification of customer-owned files without upload.

## SoftFin
Settlement Finance OS.  
Merchant fast settlement, credit/LTV, liquidity/capital tools, and proof.  
Pilot stage. Independent of core payment execution.

## SoftPool
Interchain Liquidity & Price Alignment Control Plane.  
Observes, simulates, checks policy, and dry-runs liquidity and routes.  
Does not broadcast. Standalone from PayChain/PayPool (those are optional consumers).

## Stamana
Stablecoin Reserve & Treasury Operations Engine.  
Policy-bound reserve inventory, coverage, portion allocation, approvals, and evidence.  
Chaum is the institutional portal powered by Stamana.  
Live fund movement defaults off.

## Midgo
Identity and safe-payment related MVP (OpenDID based).  
Handles identity sessions and trust-related flows.  
Optional integration with other Soft* products.

## Starail
Independent pre-execution control plane for stablecoin and programmable-money rails.  
Evaluates policy, compliance, risk, and rail eligibility before signing.  
Returns an execution authorization. Does not sign or custody funds.  
Soft* products are optional reference integrations.

## AEGIS
Sovereign crypto intelligence workstation (government PoC/demo).  
Address search, risk signals, investigation graph, case workspace.  
Not a production Chainalysis/TRM replacement at MVP stage.

## OnPay
Independent Payment Execution & Merchant Operations platform.  
Connects checkout, payment execution, refunds, settlement, and reconciliation across providers.  
Owns actual payment execution and merchant financial operations (ledger, settlement, reconciliation, payout).  
SoftPay, SoftPG, and SoftAgent are optional; OnPay works standalone for merchant payments.

## SoftAccess
Agent Access & Spend surface (within SoftAgent ecosystem).  
External-facing access and spend controls for agents.  
Connects via public API. Does not replace SoftPay or SoftPG.

## Shared connection rules
- Public API only
- Public IDs only
- Signed webhooks
- Idempotency-Key
- No shared databases

See also: [softblock-hub-alignment.md](./softblock-hub-alignment.md)
