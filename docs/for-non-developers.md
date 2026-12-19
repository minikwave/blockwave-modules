# For Non-Developers

## What SoftAgent and SoftPay do

- **SoftAgent** decides what an AI agent is allowed to do with money.
- **SoftPay** actually sends the payment.
- Open-source tools (like x402 Evidence Check) let anyone verify the result independently.

## Simple flow

1. Agent wants to pay for something
2. It asks for approval if needed
3. SoftPay sends the money
4. A receipt is created
5. Anyone can check that the payment really happened

## What you can try today

- [x402 Evidence Check demo](https://github.com/minikwave/x402-evidence-check) — paste a transaction and see if the payment matches
- No account or wallet required for the check itself

## Key ideas in plain language

- **Receipt** — proof that a payment was attempted
- **Confirmed** — the money actually moved on the blockchain
- **Public reference** — a shareable ID (like `rcpt_...`) that others can use to verify without seeing private data

Everything is designed so SoftPay executes and independent tools can verify.
