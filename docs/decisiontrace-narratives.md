# Writing DecisionTrace Narratives

Narratives should be understandable by non-developers.

## Good examples

- "Payment of 0.005 USDC was confirmed on Base."
- "The receipt amount did not match the approved amount."
- "Waiting for a human to review this payment."
- "Payment succeeded, but the service did not respond. Needs attention."

## Avoid

- Internal error codes without explanation
- Long technical stack traces
- Assuming the reader knows what "rcpt_" or "eip155" means

## Status + Narrative pairing

| Status | Example narrative |
|--------|-------------------|
| PASSED | Payment confirmed and service delivered. |
| FAILED | Payment amount did not match what was approved. |
| NEEDS_ATTENTION | Payment went through, but we could not confirm the service responded. |

Keep narratives short, specific, and actionable.
