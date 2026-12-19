# Real-Use Checklist (Non-Developers)

Short list of things you can do today to see the system work.

## Check a real payment

1. Open the [x402 Evidence Check demo](https://github.com/minikwave/x402-evidence-check).
2. Find a Base USDC transaction (from a block explorer or your wallet).
3. Paste the transaction hash, payer, payee, and amount (smallest units).
4. Click **Check payment**.
5. You should see "Payment confirmed" or a clear reason why not.

Sample values are only for testing the form. They will not confirm a real payment.

## See an agent-style flow without money

1. Look at [softagent-examples](https://github.com/minikwave/softagent-examples).
2. Read `FOR-NON-DEVELOPERS.md` and the `end-to-end-demo` folder.
3. No SoftAgent or SoftPay account is required.

## Understand the products

- Short descriptions: [softblock-product-blurbs.md](./softblock-product-blurbs.md)
- How they connect: [softblock-flow-notes.md](./softblock-flow-notes.md)
- What is ready vs blocked: [softblock-p0-priorities.md](./softblock-p0-priorities.md)
- What can be safely added in private cores: [private-core-safe-reinforcement.md](./private-core-safe-reinforcement.md)

## Key reminders

- Payment success is not the same as the task succeeding.
- Timeout or "indeterminate" means we are not sure yet. Check the status before trying again.
- Public tools only use public references. They do not need private keys or shared databases.

## Writing messages

If you add labels or notes, follow the [UX Writing Guide](./ux-writing-for-non-developers.md).

Everything is designed so SoftPay executes and independent tools can verify.
