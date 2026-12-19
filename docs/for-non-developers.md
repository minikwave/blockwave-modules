# For Non-Developers

## What SoftAgent and SoftPay do

- **SoftAgent** decides what an AI agent is allowed to do with money.
- **SoftPay** actually sends the payment.
- Open-source tools let anyone verify the result independently.

## Simple flow

1. Agent wants to pay for something
2. It asks for approval if needed
3. SoftPay sends the money
4. A receipt is created
5. Anyone can check that the payment really happened

## What you can try today

See the short list: [Try these 3 things today](./try-today.md).  
Full checklist: [Real-Use Checklist](./real-use-checklist.md).

No account or wallet is required.

## Practical next steps

- Want to check a real payment? Use the [x402 Evidence Check demo](https://github.com/minikwave/x402-evidence-check). Paste a Base USDC transaction.
- Want to see the full story without real money? Look at [softagent-examples](https://github.com/minikwave/softagent-examples).
- Writing labels or messages? Follow the [UX Writing Guide](./ux-writing-for-non-developers.md).
- Curious about product boundaries? See [softblock-product-blurbs.md](./softblock-product-blurbs.md) and [softblock-flow-notes.md](./softblock-flow-notes.md).
- Operator quick reference: [operator-one-pager.md](./operator-one-pager.md).

## Key ideas in plain language

- **Receipt** — proof that a payment was attempted
- **Confirmed** — the money actually moved on the blockchain
- **Public reference** — a shareable ID (like `rcpt_...`) that others can use to verify without seeing private data
- **Indeterminate** — we are not sure yet. Check the status before trying again. Do not treat it as a failure.

## Reading past decisions

When an agent finishes, it can leave a short note explaining what happened.  
See [decisiontrace-narratives.md](./decisiontrace-narratives.md) for examples of clear notes.

## Writing clear text

If you are adding labels, messages, or notes, follow the [UX Writing Guide for Non-Developers](./ux-writing-for-non-developers.md).

Everything is designed so SoftPay executes and independent tools can verify.
