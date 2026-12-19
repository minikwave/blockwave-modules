# Private Core — Safe Reinforcement Notes

What can be added or improved in private Soft* repos **without changing existing core code**.

These are additive only: new docs, new examples, new non-breaking endpoints, UX copy, or external verification tools.  
They do not rewrite payment execution, approval authority, ledger SSOT, or money-moving paths.

## SoftAgent

**Safe to add**
- More DecisionTrace narrative examples (plain language) in docs or console help
- Console UX copy on `/spend`, `/runs`, `/approvals` that explains NEEDS_ATTENTION vs FAILED_SAFE
- Additional standalone golden-path demos that stay peer-OFF
- Short operator notes: "quoted ≤ approvedMax", "plan hash rebinds on change", "timeout = do not cancel yet"
- Public-facing one-pagers that match COMPETE positioning (control runtime, not smartest agent)

**Do not touch**
- Approval authority, plan hash, capture FSM, budget reservation
- SoftPG PaymentGateway as the only runtime charge path
- verify:core / verify:standalone independence

**Blocked on human**
- Live SoftPG key proof (SA-04)

## SoftPay

**Safe to add**
- Merchant-facing recovery cards: "Status is indeterminate — we will check the provider before any retry"
- Console execution inspector tooltips (ownership, recover, reconcile)
- Additional fixture-based certification scenarios (no live keys)
- External verification examples that only use public receipt refs
- Notes that Protocol ≠ Rail and that Soft* integration profiles stay optional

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
- Settlement repair evidence explanations (append-only, never dispatches funds)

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
- Execution-quality metadata examples (quote vs actual, latency) as optional fields

**Do not touch**
- Engine planes (ledger, evidence, recon)
- PayChain independence

## SoftRouter

**Safe to add**
- RouteDecision / ExecutionPlan example outputs (best + alternatives + reason)
- Handoff envelope documentation for SoftPay / OnPay / NEXPORT
- Notes that SoftRouter never broadcasts and that single-rail cases often do not need it

**Do not touch**
- Scoring, constraints, revalidate logic
- Live on-chain broadcast ban

## NEXPORT

**Safe to add**
- Sandbox-stage honesty banners on landing and console
- FundingIntent vs BalanceAccount explanation
- Embed / SDK usage examples that stay in sandbox
- Clear separation notes: wallet-level signing policy ≠ SoftPG commercial spend policy

**Do not touch**
- Custody modes, key backends, production WaaS claims
- G1/G2/G3 gates

## SoftPG

**Safe to add**
- OrderCandidate → ValidatedOrder → PaymentIntent flow diagrams and sample payloads
- Notes that SoftPG does not decide "should we buy" with an LLM
- Commerce path opt-in documentation (`commerce: true`)

**Do not touch**
- Internal Credit reservation logic
- SoftAgent as optional caller

## OnPay

**Safe to add**
- Merchant path diagrams (checkout → capture → settlement → recon)
- Notes that SoftPay / SoftPG / SoftAgent are optional
- UNKNOWN (timeout) guidance: do not auto-failover

**Do not touch**
- Provider adapter execution logic
- Settlement and reconciliation ownership

## Shared Safe Pattern

- New markdown docs in `docs/`
- New example scripts that only call public APIs or use fixtures
- UX copy and labels on existing consoles (no state machine change)
- External open-source verifiers that only consume public refs (`rcpt_`, transaction hashes, proof IDs)
- Railway + Aiven only. No GitHub Actions.
- Non-developer language for any new operator-facing text

## Concrete Next Additive Candidates (no core change)

1. SoftAgent: short "Why this payment happened" narrative templates for console — **public templates ready** in [decisiontrace-narratives.md](./decisiontrace-narratives.md)
2. SoftPay: merchant recovery card copy for INDETERMINATE states — **phrases ready** in [operator-one-pager.md](./operator-one-pager.md)
3. SoftMint: IEUM case-study page that never calls itself SoftMint — already covered in blurbs and flow notes
4. SoftRouter: sample RouteDecision JSON that includes alternatives and reason — can be added as a public example when needed
5. Cross-product: one-page "what each product owns" table for operators — **ready** in [operator-one-pager.md](./operator-one-pager.md)

## What Is Never Safe Here

- Changing existing money-moving, approval, or ledger core logic
- Making any Soft* product a hard dependency of another
- Claiming live provider certification or production custody without evidence
- Sharing databases or internal IDs across products

See also:
- [softblock-p0-priorities.md](./softblock-p0-priorities.md)
- [softblock-flow-notes.md](./softblock-flow-notes.md)
- [softblock-product-blurbs.md](./softblock-product-blurbs.md)
- [operator-one-pager.md](./operator-one-pager.md)
