# From route selection to a late payment response

This exercise uses invented units and an offline fixture. It describes operator decisions without invoking production services.

## Why route A wins

The example requires completion within five minutes. Compare the [candidate data](../examples/route-decision.json).

| Candidate | Estimated minutes | Fee units | Decision |
| --- | ---: | ---: | --- |
| A | 2 | 2 | Meets the deadline. |
| B | 8 | 1 | Cheaper, but too slow for this request. |

SoftRouter compares eligible routes by fee, then time. The example records both the alternative and the reason it was excluded. If the deadline moves to eight minutes, both qualify and B wins. With a one-minute deadline neither qualifies. Expired quotes need a new comparison. Signing and submission belong to a separate executor.

Run `node --test examples/route-decision.test.mjs` to check the example. The test implements only the rule above and does not contact any network or execute a payment.

## What the merchant sees

> Checking payment status. Please do not pay again. Keep the original order number so support can trace the request.

| Observation | Next action | Keep on record |
| --- | --- | --- |
| Provider response timed out or may be late | Show the pending message. Look up the original order. Do not submit again or switch providers. | Order reference, original attempt reference and time |
| Provider confirms a charge, order result is missing | Recover the order outcome under the same reference. Hold any second charge. | Provider receipt and order status |
| Receipt and ledger disagree | Stop reconciliation and refer the discrepancy to the operator. | Differing amount, asset or beneficiary and evidence sources |
| Provider confirms failure without a debit | Confirm the original attempt can no longer settle and follow the approved retry policy. | Failure evidence and any new attempt reference |
| Charge, order and ledger all match | Mark the order reconciled. Handle any refund as a separately authorized operation. | Matched records and reconciliation time |

SoftPay manages execution status for its own attempts. OnPay can run a merchant checkout independently. A route decision, a timeout or a repeatable simulation alone cannot confirm a debit.

## How to investigate a different result

For a synthetic order, suppose approval appears once and the receipt event arrives twice. Use the following division of work to structure the investigation. These are examples of responsibilities, not evidence of a deployed integration.

| Role | Question | Example output |
| --- | --- | --- |
| SoftFlow | Which paths should be exercised? | Approval, payment, duplicate notification and a single settlement. |
| BlockCore | What inputs and environment were present? | Event order, initial balances and version identifiers. |
| Rethium | Does replay under the same conditions reproduce the expected result? | One or two recorded charges, event differences and resulting state. |
| Areth | Which condition explains the discrepancy? | Compare one notification against two while holding the initial state constant. Record the hypothesis and its limits. |

A matching replay still needs an independent ledger and order check for any real payment.

[IEUM case](ieum-softmint-case.md) · [Operator roles](operator-one-pager.md)

