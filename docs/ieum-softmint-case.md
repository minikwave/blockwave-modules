# IEUM and the SoftMint workflow

IEUM is a collaboration case illustrating how SoftMint can support issuance and redemption. SoftMint coordinates requests, approvals and reserve checks. The case has its own interface and institutional roles. It adds no dependency to the core product.

[Open the IEUM redemption demo](https://softmint-demo.up.railway.app/share/ieum). This walkthrough uses simulated data. It makes no claim about live issuance, custody or settlement.

## Follow one redemption

| Stage | What the operator checks | What can still be missing |
| --- | --- | --- |
| Request | Match the request reference, amount and unit. | A submitted request still needs review. |
| Review | Compare the authorized amount with the request and check reserve availability. | An insufficient reserve or a changed request needs review again. |
| Approval | Identify which version was approved and by which role. | Approval alone cannot establish that a payout occurred. |
| Payout | Match the separate payment reference to that request. | If the response is late, query the existing reference. Keep the outcome open. |
| Reconciliation | Compare the payout and bank or settlement entry with the ledger. | Escalate differences and preserve the original records. |

A sample showing an approval and no payout record should remain open. A later payment update can resolve the payout step. Record settlement separately once its evidence is available.

[Operator roles](operator-one-pager.md) · [Delayed response example](operator-worked-examples.md)

