# Where ZK Could Fit (If Needed)

This note describes possible places for zero-knowledge proofs **without changing SoftAgent or SoftPay core**.

## Current Model (No ZK Required)
- SoftPay executes and issues a public receipt ref (`rcpt_` or tx hash).
- Independent tools (x402-evidence-check, verification-core) re-check public evidence.
- Decision is PASSED / FAILED / NEEDS_ATTENTION.

ZK is optional. The system works with public on-chain data and receipts today.

## Possible ZK Placement (Future, Non-Core)

| Place | What it could prove | Who would use it | Impact on core |
|-------|---------------------|------------------|----------------|
| **Verification layer** | "This receipt matches a private policy without revealing the policy" | External verifier or SoftAgent adapter | None. Optional input to verification-core style check |
| **Receipt enhancement** | "Payment happened under these constraints" attached to `rcpt_` | SoftPay could optionally attach a proof | SoftPay remains source of truth; proof is extra public ref |
| **Cross-chain / private amount** | Amount or payer hidden but settlement confirmed | Independent tool | Stays outside SoftPay execution |
| **Agent memory / DecisionTrace** | "This decision followed policy X" without storing full policy | Optional pgvector or trace extension | Additive only |

## Recommended Approach If ZK Is Added Later
1. Keep SoftPay execution and receipt issuance unchanged.
2. Treat any ZK proof as just another **public ref** in `evidence_refs`.
3. Let verification-core or a new small open tool consume the proof.
4. Do not require ZK for basic PASSED / FAILED decisions.

## Current Priority
Public on-chain checks (x402-evidence-check) and clear DecisionTrace notes are higher priority than ZK for real-user demos and collaboration.

See also: [softpay-receipt-patterns.md](./softpay-receipt-patterns.md), [x402-evidence-check](https://github.com/minikwave/x402-evidence-check).
