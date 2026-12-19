# DecisionTrace Narratives (Plain Language)

Examples of short notes an operator or non-developer can read after an agent run.

These are additive templates. They do not change SoftAgent core.

## Successful payment

> Paid 0.005 USDC for API access.  
> Approval was required and received.  
> Receipt saved. Anyone can check the public reference later.

## Waiting (indeterminate)

> Payment status is not confirmed yet.  
> We will check the provider before deciding.  
> Do not treat this as a failure and do not start a second payment.

## Needs attention

> Something needs a look.  
> The payment may have been submitted but we are not sure of the final result.  
> Next step: look up the status, then recover or cancel according to the result.

## Failed safely

> The payment was prepared but verification failed.  
> Authorization was released. No money was captured.  
> The task did not complete.

## Policy stopped it

> The agent wanted to pay, but the policy or approval limit was exceeded.  
> No payment was made.

## How to use

- Put the matching short note in the DecisionTrace or console timeline.
- Keep the public receipt ID or transaction hash so others can verify independently.
- Never say "payment succeeded" if the status is still indeterminate.

See also:
- [ux-writing-for-non-developers.md](./ux-writing-for-non-developers.md)
- [for-non-developers.md](./for-non-developers.md)
