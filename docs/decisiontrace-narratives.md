# Writing Clear Decision Notes

When an agent finishes a task, it can leave a short note.  
Write it so a non-developer can understand what happened.

## Good examples

- "Paid 0.005 USDC. The service confirmed it received the payment."
- "Payment went through, but the service did not reply. Someone should check."
- "The amount was different from what was approved. Payment stopped."
- "Waiting for a person to approve this payment."

## Status words to use

| Status | What it means for a person |
|--------|----------------------------|
| PASSED | Everything checked out. |
| FAILED | Something important did not match. Stopped. |
| NEEDS_ATTENTION | Payment may have worked, but a person should look. |

## Tips

- Say what happened in one or two sentences.
- Mention the amount if it matters.
- Avoid internal codes unless you also explain them.
- If action is needed, say who should do what.

See also the full [UX Writing Guide](./ux-writing-for-non-developers.md).
