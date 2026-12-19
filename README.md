# Blockwave Labs — Soft* Modules Overview

Public overview of the Soft* product family and independent open-source tools.

## SoftAgent
Cognitive execution runtime for AI agents that act with money.  
Flow: Intent → Plan → Policy → Approval → Execute → Verify → DecisionTrace → Recover.  
Soft* products are optional adapters. SoftAgent works standalone.

Related open-source:
- [verification-core](https://github.com/minikwave/verification-core)
- [softagent-examples](https://github.com/minikwave/softagent-examples)

## SoftPay
Payment execution layer.  
Owns payment intent, authorization, execution, receipt, refund, reconciliation.  
Supports x402 and other rails.

Related open-source:
- [x402-evidence-check](https://github.com/minikwave/x402-evidence-check)

## SoftPG
Agentic credit gateway / seller-side billing (PaymentIntent).  
Optional adapter for SoftAgent.

## SoftLedger
Receipt system of record. Asynchronous long-term proof. Optional.

## FairX402 (internal)
Agentic procurement engine inside SoftAgent.  
Owns multi-source routing and Evidence Bundle.  
Never signs or moves funds. Optional module. Not currently open-sourced.

Related open pattern:
- [agent-procurement-evidence](https://github.com/minikwave/agent-procurement-evidence)

## Independent open-source tools
| Tool | Purpose |
|------|---------|
| [verification-core](https://github.com/minikwave/verification-core) | Deterministic PASSED / FAILED / NEEDS_ATTENTION |
| [x402-evidence-check](https://github.com/minikwave/x402-evidence-check) | On-chain x402 settlement verification |
| [softagent-examples](https://github.com/minikwave/softagent-examples) | Standalone usage patterns |
| [payment-evidence-spec](https://github.com/minikwave/payment-evidence-spec) | Minimal evidence schema |
| [agent-procurement-evidence](https://github.com/minikwave/agent-procurement-evidence) | Multi-source Evidence Bundle pattern |
| receipt-lab | Policy comparison test suite (existing) |

## Shared principles
- No hard dependency between open-source tools and Soft* core.
- Evidence is public refs only.
- Amount is always a string (decimal-string).
- Payment success ≠ task success.
