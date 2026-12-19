# UX Writing Guide for Non-Developers

How to write text that non-developers can understand and act on.

Applies to demos, DecisionTrace narratives, error messages, and documentation around SoftAgent, SoftPay, and verification tools.

## Core Rules

1. **Lead with the outcome**  
   Say what happened or what the user can do, before explaining how.

2. **Use everyday words**  
   Prefer "payment went through" over "settlement verified".  
   Prefer "who paid" over "expectedPayer".

3. **Be specific and short**  
   One clear idea per sentence. Avoid stacking technical details.

4. **Tell the user what to do next**  
   Especially on failure: what to check or try.

5. **Keep status words consistent**  
   Use the same words everywhere:
   - Payment confirmed
   - Payment not confirmed
   - Needs attention

## Good vs Avoid

| Avoid | Better |
|-------|--------|
| Transaction settlement verification failed due to transfer mismatch | The amount or addresses don't match this transaction. |
| NEEDS_ATTENTION: evidence incomplete | We couldn't fully confirm this. A person should review it. |
| rcpt_ reference attached | Receipt saved. Anyone with the ID can check it later. |
| Invalid request payload | Please check the values and try again. |

## DecisionTrace Narratives

Write for a person who will read it later.

**Good**
- "Payment of 0.005 USDC was confirmed on Base."
- "The service did not respond after payment. Needs review."
- "Amount did not match the approved 10 USDC."

**Avoid**
- Raw error codes alone
- Internal IDs without context
- Assuming knowledge of x402, EIP-3009, or CAIP-2

## Demo and UI Text

- Button: "Check payment" not "Submit verification"
- Result success: "Payment confirmed. The money moved as expected."
- Result failure: "Payment not confirmed. Double-check the transaction and addresses."
- Help text: explain with an example ("5000 = 0.005 USDC")

## Error Messages

Structure:
1. What went wrong (plain language)
2. What the user can do

Example:  
"We couldn't find this transaction. Make sure the hash is from Base and try again."

## Public References

When mentioning receipt IDs or transaction hashes:
- Call them "receipt ID" or "transaction link" first
- Show the actual value second
- Explain that others can use it to verify without seeing private data

## Checklist Before Shipping Text

- [ ] Can a non-developer understand the main point in one reading?
- [ ] Is the next action clear on errors?
- [ ] Are status words consistent with other screens?
- [ ] Did we avoid unexplained jargon?
- [ ] Is the tone helpful, not blaming?

This guide aligns with the principle that SoftPay executes, SoftAgent decides, and open-source tools help anyone verify.
