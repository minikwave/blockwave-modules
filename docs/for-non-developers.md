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

No account or wallet is required.

## Key ideas in plain language

- **Receipt** — proof that a payment was attempted
- **Confirmed** — the money actually moved on the blockchain
- **Public reference** — a shareable ID (like `rcpt_...`) that others can use to verify without seeing private data

## Reading past decisions

When an agent finishes, it can leave a short note explaining what happened.  
See [decisiontrace-narratives.md](./decisiontrace-narratives.md) for examples of clear notes.

## Writing clear text

If you are adding labels, messages, or notes, follow the [UX Writing Guide for Non-Developers](./ux-writing-for-non-developers.md).

Everything is designed so SoftPay executes and independent tools can verify.
