# SoftBlock P0 Priorities (Public Summary)

High-level priorities that can be advanced without live provider credentials or private code changes.  
Derived from private product status and TODO docs. Does not include implementation details.

## Immediate / Doable Now (No Live Keys Required)

| Area | Item | Why it matters | Status |
|------|------|----------------|--------|
| Public docs | Keep Soft* boundaries and flow notes accurate | Hub alignment, external clarity | In progress |
| Public docs | Explicit IEUM ≠ SoftMint | Avoid product confusion | Done in blurbs |
| Public docs | Timeout ≠ Failed, Indeterminate recovery | Correctness honesty | Documented |
| Public docs | SoftRouter does not broadcast | Boundary clarity | Documented |
| Public docs | OnPay / SoftPay / SoftPG / SoftAgent separation | Merchant vs agent vs execution | Documented |
| Public docs | NEXPORT sandbox stage honesty | Avoid production WaaS claim | Documented |
| Public docs | Stamana portion-only allocation | Reserve safety | Documented |
| Public demos | Non-developer UX on existing public tools | Usability | Existing |

## Blocked on Human / Live Credentials

| Product | Item | Blocker |
|---------|------|---------|
| SoftMint | IEUM BFF `/ready=200` | Real institution OIDC + tenant mapping |
| SoftMint | Scheduler canaries | SRE alert webhook + tenant config |
| SoftMint | Live Settler / provider verification | Real provider credentials + evidence |
| SoftPay | Toss Golden Rail live E2E | `TOSS_SECRET_KEY` + staging evidence |
| SoftPay | Certification live matrix | Per-capability live proof |
| SoftAgent | SoftPG live path (SA-04) | Live SoftPG key (not sk_test) |
| SoftAgent | Live estimated/quoted/captured proof | Live SoftPG E2E |
| NEXPORT | Production custodial WaaS claims | G1 (MPC/HSM) + G2 (ledger/recon) + G3 (AML) |
| NEXPORT | Live smoke / pilot blockers | External inputs |

## Shared Correctness Principles (P0)

- Timeout / unknown outcome is **not** failure.
- Indeterminate requires status lookup before any retry.
- Public API, public IDs, signed webhooks, Idempotency-Key only.
- No shared databases between products.
- Optional adapters, not hard dependencies.
- Amount is decimal-string.
- Payment success ≠ task success.
- Workflow completed ≠ money moved (SoftMint).
- Route planned ≠ executed (SoftRouter).
- Explicit selected portion only (Stamana).

## Recommended Next Public Actions

1. Continue refining product blurbs and flow notes as private definitions stabilize.
2. Keep BWL Hub alignment document up to date with IEUM distinction and SoftLedger/SoftMint separation.
3. Add short non-developer summaries where public demos exist.
4. Do not claim live provider certification or production custodial WaaS without evidence.

## What Is Not a P0 Here

- Rewriting private Soft* core.
- Publishing private implementation code.
- Claiming live rails or production custody without credentials and proof.

See also:
- [softblock-product-blurbs.md](./softblock-product-blurbs.md)
- [softblock-flow-notes.md](./softblock-flow-notes.md)
- [softblock-hub-alignment.md](./softblock-hub-alignment.md)
