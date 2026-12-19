# How it fits together

```mermaid
graph TD
  A[Agent wants to pay] --> B[Gets approval if needed]
  B --> C[SoftPay sends the money]
  C --> D[Receipt is created]
  D --> E[Anyone can check it]
  E --> F[Clear result: confirmed or not]
```

**In plain language**

- The agent decides what to do.
- SoftPay actually sends the payment.
- A receipt ID is saved.
- Independent tools (like the x402 checker) let anyone verify the money moved.
- The final note should be understandable by non-developers.

Want to see it in action? [Try these 3 things today](./try-today.md).

See also [For Non-Developers](./for-non-developers.md) and the [UX Writing Guide](./ux-writing-for-non-developers.md).
