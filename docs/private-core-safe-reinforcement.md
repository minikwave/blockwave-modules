# Private Core — Safe Reinforcement Notes

What can be added or improved in private Soft* repos **without changing existing core code**.

These are additive only: new docs, new examples, new non-breaking endpoints, UX copy, or external verification tools.  
They do not rewrite payment execution, approval authority, ledger SSOT, or money-moving paths.

## SoftAgent

**Safe to add**
- More DecisionTrace narrative examples (plain language)
- Console UX copy improvements on `/spend`, `/runs`, `/approvals` (no logic change)
- Additional standalone golden-path demos that stay peer-OFF
- Public-facing notes that timeout = NEEDS_ATTENTION / unknownOutcome

**Do not touch**
- Approval authority, plan hash, capture FSM, budget reservation
- SoftPG PaymentGateway as the only runtime charge path
- verify:core / verify:standalone independence

**Blocked on human**
- Live SoftPG key proof (SA-04)

## SoftPay

**Safe to add**
- Merchant-facing recovery guidance (INDETERMINATE → lookup, never auto-retry)
- Console execution inspector copy improvements
- Additional fixture-based certification scenarios
- External verification examples that only use public receipt refs

**Do not touch**
- PaymentExecution lifecycle, claimAttemptForProviderSubmit, recover logic
- Timeout → INDETERMINATE rule
- Soft* optional integration profile boundary

**Blocked on human**
- Toss Golden Rail live evidence
- Live provider certification matrix

## SoftMint

**Safe to add**
- Operator-facing explanations that workflow completed ≠ money moved
- EvidenceGraph lineage notes (derived only)
- IEUM case-study pages that clearly say IEUM ≠ SoftMint

**Do not touch**
- MoneyOperation / Ledger / Settlement / Reserve SSOT
- Durable workflow scheduler activation (still OFF)
- Session-BFF credential mapping

**Blocked on human**
- Real institution OIDC for IEUM BFF ready
- Live Settler / provider credentials

## SoftLedger

**Safe to add**
- Journal / reconciliation example packs (CSV studio samples)
- Proof bundle verification examples that stay chain-optional
- Public notes: Event ≠ Ledger ≠ Proof ≠ Reconciled Truth

**Do not touch**
- Engine planes (ledger, evidence, recon)
- PayChain independence

## SoftRouter

**Safe to add**
- RouteDecision / ExecutionPlan example outputs
- Handoff envelope documentation for SoftPay / OnPay / NEXPORT
- Notes that SoftRouter never broadcasts

**Do not touch**
- Scoring, constraints, revalidate logic
- Live on-chain broadcast ban

## NEXPORT

**Safe to add**
- Sandbox-stage honesty banners
- FundingIntent vs BalanceAccount explanation
- Embed / SDK usage examples that stay in sandbox

**Do not touch**
- Custody modes, key backends, production WaaS claims
- G1/G2/G3 gates

## Shared Safe Pattern

- New markdown docs in `docs/`
- New example scripts that only call public APIs or use fixtures
- UX copy and labels on existing consoles (no state machine change)
- External open-source verifiers that only consume public refs (`rcpt_`, transaction hashes, proof IDs)
- Railway + Aiven only. No GitHub Actions.

## What Is Never Safe Here

- Changing existing money-moving, approval, or ledger core logic
- Making any Soft* product a hard dependency of another
- Claiming live provider certification or production custody without evidence
- Sharing databases or internal IDs across products

See also:
- [softblock-p0-priorities.md](./softblock-p0-priorities.md)
- [softblock-flow-notes.md](./softblock-flow-notes.md)
- [softblock-product-blurbs.md](./softblock-product-blurbs.md)
