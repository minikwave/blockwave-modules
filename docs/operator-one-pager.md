# Operator One-Pager — What Each Product Owns

Short reference for operators. No private code. Additive only.

## Who owns what

| Question | Owner | Notes |
|----------|-------|-------|
| Should this agent pay? | SoftAgent | Approval, policy, DecisionTrace. Soft* optional. |
| Turn agent action into billable event | SoftPG | OrderCandidate → ValidatedOrder → PaymentIntent. |
| Actually send the payment | SoftPay | Multi-rail execution. Timeout = Indeterminate. |
| Merchant checkout & settlement | OnPay | Works standalone. SoftPay optional. |
| Wallet, signing, account ops | NEXPORT | Sandbox stage. Does not decide what to buy. |
| Record, prove, reconcile | SoftLedger | Event → Journal → Proof → Recon. Chain optional. |
| Plan the best route | SoftRouter | RouteDecision + plan. Does not broadcast. |
| Digital money ops (issuance, reserve) | SoftMint | Workflow orchestrates; money SSOT is separate. [IEUM](ieum-softmint-case.md) illustrates this workflow. |
| Stablecoin reserve portion allocation | Stamana | Explicit selected portion only. Live movement off by default. |

## Shared rules

- Public API, public IDs, signed webhooks, Idempotency-Key only.
- No shared databases.
- Timeout / unknown is not failure. Look up status before any retry.
- Payment success ≠ task success.
- Amount is decimal-string.

## Quick recovery phrases

- **SoftAgent**: "The task is waiting. We will check the payment status before deciding."
- **SoftPay**: "Status is indeterminate. We will look up the provider before any retry."
- **SoftMint**: "Workflow finished. That does not mean money moved."
- **SoftRouter**: "Route planned. Execution happens in the chosen system."

See also:
- [softblock-product-blurbs.md](./softblock-product-blurbs.md)
- [softblock-flow-notes.md](./softblock-flow-notes.md)
- [private-core-safe-reinforcement.md](./private-core-safe-reinforcement.md)


See the [worked route decision, late response and replay examples](operator-worked-examples.md).
