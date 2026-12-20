# Blockwave Labs — Soft* Modules Overview

Public overview of the Soft* product family and independent open-source tools.

Agents decide. SoftPay executes. Open-source tools verify.

**New here?** Start with [For Non-Developers](./docs/for-non-developers.md).  
Want to try something now? See [Try these 3 things today](./docs/try-today.md) or the [Real-Use Checklist](./docs/real-use-checklist.md).  
Writing UI text or notes? See the [UX Writing Guide for Non-Developers](./docs/ux-writing-for-non-developers.md).  
Aligning with BWL Hub SoftBlock? See [softblock-hub-alignment.md](./docs/softblock-hub-alignment.md), [softblock-product-blurbs.md](./docs/softblock-product-blurbs.md), [softblock-flow-notes.md](./docs/softblock-flow-notes.md), [softblock-p0-priorities.md](./docs/softblock-p0-priorities.md), and [private-core-safe-reinforcement.md](./docs/private-core-safe-reinforcement.md).

## Work through one synthetic example

- [Why a route wins and what to do when payment status is unknown](docs/operator-worked-examples.md) includes a reproducible route decision and a merchant recovery checklist.
- [IEUM as a SoftMint application case](docs/ieum-softmint-case.md) separates the workflow from approval, payout and settlement evidence.
- [Nine operator roles](docs/operator-one-pager.md) maps decisions to the product responsible for them.

Run `node --test examples/route-decision.test.mjs` from the repository root. The fixture is illustrative and offline. It contains no account data or payment instructions.

## Infrastructure
Only **Railway** (apps / workers) and **Aiven** (managed data) are used.  
See [INFRASTRUCTURE.md](./INFRASTRUCTURE.md), [AIVEN.md](./AIVEN.md), and [PGVECTOR.md](./PGVECTOR.md).

## SoftAgent
Cognitive execution runtime for AI agents that act with money.  
Flow: Intent → Plan → Policy → Approval → Execute → Verify → DecisionTrace → Recover.  
Soft* products are optional adapters. SoftAgent works standalone.  
Not a wallet or payment processor.

**Technology notes**  
TypeScript monorepo. Postgres (Aiven) for durable Approval / Run / Budget.  
Deployed on Railway.  
Verification is a first-class layer (PASSED / FAILED / NEEDS_ATTENTION).  
Amount is decimal-string. Evidence is public refs only.  
Useful Aiven extensions and sketches:  
- pgvector — see [PGVECTOR.md](./PGVECTOR.md), [examples/softagent-pgvector.sql](./examples/softagent-pgvector.sql), [examples/softagent-decisiontrace-embedding.sql](./examples/softagent-decisiontrace-embedding.sql)  
- timescaledb — see [examples/softagent-timescale-pgvector.sql](./examples/softagent-timescale-pgvector.sql)  
- pg_cron — see [examples/softagent-pg-cron.sql](./examples/softagent-pg-cron.sql)  
- pgaudit — see [examples/softagent-pgaudit.sql](./examples/softagent-pgaudit.sql)  
- Approval / Budget — see [examples/softagent-approval-budget.sql](./examples/softagent-approval-budget.sql) and [docs/softagent-approval-design.md](./docs/softagent-approval-design.md)  
- Run — see [examples/softagent-run.sql](./examples/softagent-run.sql) and [docs/softagent-run-design.md](./docs/softagent-run-design.md)  
- DecisionTrace — see [docs/softagent-decisiontrace-design.md](./docs/softagent-decisiontrace-design.md)

Related open-source:
- [verification-core](https://github.com/minikwave/verification-core)
- [softagent-examples](https://github.com/minikwave/softagent-examples)

## SoftPay
Multi-rail payment execution runtime.  
Owns payment intent, authorization, execution, receipt, refund, reconciliation.  
Does not replace SoftPG, SoftLedger, SoftRouter, or OnPay.

**Technology notes**  
Handles actual settlement. SoftAgent never holds keys.  
Receipt IDs typically start with `rcpt_`.  
x402 exact / EIP-3009 patterns are supported via adapters.  
Typically hosted on Railway.  
Receipt connection patterns: see [docs/softpay-receipt-patterns.md](./docs/softpay-receipt-patterns.md) and [examples/softpay-receipt-connection.sql](./examples/softpay-receipt-connection.sql)  
ZK (if ever needed): see [docs/zk-placement.md](./docs/zk-placement.md) — optional, does not change core.

Related open-source:
- [x402-evidence-check](https://github.com/minikwave/x402-evidence-check) — includes a simple demo UI for non-developers

## SoftPG
Agentic commerce and billing gateway.  
Turns agent actions into authorized, billable events and receipts.  
Optional adapter for SoftAgent. Not a PG/PSP.

## SoftLedger
Programmable ledger, proof, and reconciliation engine/SDK.  
Turns events into auditable journal state and reconcilable truth.  
Separate from PayChain. Chain-optional. Independent of SoftPay execution.

## SoftMint
Digital money operations control plane.  
Issuance/redemption requests, reserve, collateral, approvals, and reconciliation.  
[IEUM](docs/ieum-softmint-case.md) illustrates an application of the SoftMint workflow in a collaboration.

## SoftRouter
Financial routing engine.  
Computes optimal asset/chain/venue/settlement path and produces an execution plan.  
Does not broadcast or sign. Hands off to an executor (SoftPay, OnPay, NEXPORT, etc.).

## NEXPORT
Wallet and account infrastructure (sandbox/PoC stage).  
Account operations, device approval, and operational ledger.  
Not a production custodial wallet or settlement system.

## SoftField
Scenario-to-deployment workspace.  
Models situations, simulates them, and produces adoption blueprints.  
Includes offline entitlement scenarios. Composes other Soft* products via adapters.

## SoftAsset
Tokenized asset / securities control plane.  
Manages instrument and ownership state. Pilot / sandbox oriented.

## SoftPoint
Programmable credit engine.  
Tracks credit flows with ledger, receipts, policy, and audit.

## SoftArchive
Sealed records and evidence package infrastructure.  
Archives, seals, and packages records for external verification.

## SoftFin
Settlement finance OS.  
Merchant fast settlement, credit/LTV, and capital tools. Pilot stage.

## SoftPool
Interchain liquidity and price alignment control plane.  
Observes, simulates, and dry-runs. Does not broadcast. Standalone from PayChain.

## Stamana
Stablecoin reserve and treasury operations engine.  
Policy-bound reserve inventory and portion allocation. Chaum is the institutional portal. Live movement defaults off.

## Midgo
Identity and safe-payment related MVP.  
Handles identity sessions and trust flows. Optional Soft* integration.

## Starail
Pre-execution control plane for stablecoin rails.  
Evaluates policy and eligibility before signing. Returns authorization. Does not sign or custody.

## AEGIS
Sovereign crypto intelligence workstation (government PoC).  
Address search, risk signals, investigation graph. Not a production chain-analytics replacement.

## OnPay
Independent payment execution and merchant operations platform.  
Checkout, execution, refunds, settlement, and reconciliation across providers.  
Works standalone for merchant payments. SoftPay / SoftPG / SoftAgent are optional.

## SoftAccess
Agent access and spend surface.  
External-facing controls for agent access and spend.  
Connects via public API. Does not replace SoftPay or SoftPG.

## FairX402 (internal)
Agentic procurement engine inside SoftAgent.  
Owns multi-source routing and Evidence Bundle.  
Never signs or moves funds. Optional module. Not currently open-sourced.

**Technology notes**  
Lives in SoftAgent monorepo (`packages/fairx402/*`).  
PaymentPort is implemented by SoftPay.  
Evidence Bundle links claims → provider responses → receipt refs.

Related open pattern:
- [agent-procurement-evidence](https://github.com/minikwave/agent-procurement-evidence)

## Independent open-source tools
| Tool | Purpose | Status |
|------|---------|--------|
| [verification-core](https://github.com/minikwave/verification-core) | Deterministic PASSED / FAILED / NEEDS_ATTENTION | Existing, mature |
| [x402-evidence-check](https://github.com/minikwave/x402-evidence-check) | On-chain settlement check + non-dev demo UI | New |
| [softagent-examples](https://github.com/minikwave/softagent-examples) | Standalone usage patterns and demos | New |
| [payment-evidence-spec](https://github.com/minikwave/payment-evidence-spec) | Minimal evidence schema | New |
| [agent-procurement-evidence](https://github.com/minikwave/agent-procurement-evidence) | Multi-source Evidence Bundle pattern | New |
| receipt-lab | Policy comparison test suite | Existing |

## Shared principles
- No hard dependency between open-source tools and Soft* core.
- Evidence is public refs only.
- Amount is always a string (decimal-string).
- Payment success ≠ task success.
- SoftPay executes. SoftAgent decides. Open-source tools verify externally.
- Public API, public IDs, signed webhooks, idempotency keys only. No shared databases.
- Infrastructure: Railway + Aiven only.
