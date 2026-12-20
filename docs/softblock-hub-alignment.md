# SoftBlock Product Alignment (for BWL Hub)

This note prepares updates so BWL Hub SoftBlock section better matches actual products.  
Public minikwave repos are independent verification/examples only. They do not replace Soft* core.

Detailed public blurbs: [softblock-product-blurbs.md](./softblock-product-blurbs.md).  
High-level flow notes: [softblock-flow-notes.md](./softblock-flow-notes.md).  
P0 priorities: [softblock-p0-priorities.md](./softblock-p0-priorities.md).

## Important Distinctions
- [IEUM](ieum-softmint-case.md) is a collaboration case illustrating how the SoftMint workflow can be applied to issuance and redemption. Keep the case separate from the product listing.
- **SoftMint** is a distinct product: digital-money operations control plane (issuance requests, reserve, approvals).
- **SoftLedger** is a distinct product: programmable ledger, proof, and reconciliation engine. Separate from PayChain.
- **SoftRouter** computes routes and execution plans but does not broadcast.
- **NEXPORT** is wallet/account infrastructure (sandbox stage). Listed on Hub with limited public detail.
- **OnPay** is an independent merchant payment operations platform. SoftPay is optional for it.

## Current Public minikwave Repos Related to SoftBlock

| Repo | What it actually is | SoftBlock product it supports | Completeness |
|------|---------------------|-------------------------------|--------------|
| blockwave-modules | Overview + schema sketches + docs | SoftAgent, SoftPay, SoftLedger, SoftMint, SoftRouter (blurbs + flow notes) | Medium (docs) |
| x402-evidence-check | On-chain USDC settlement check + demo UI | SoftPay verification | High for its scope |
| verification-core | Deterministic evidence policy checks | SoftAgent / SoftPay verification layer | High |
| softagent-examples | Standalone flow demos | SoftAgent-style patterns | Medium |
| payment-evidence-spec | Minimal evidence schema | Cross-product evidence | Medium |
| receipt-lab | Policy comparison test suite | Verification policies | High |

No dedicated public core repos exist for SoftMint, SoftRouter, SoftLedger, SoftPG, NEXPORT, OnPay, etc.

## Products on BWL Hub SoftBlock That Need Clearer Separation

| Product | Current Hub status | Recommended clarification |
|---------|--------------------|---------------------------|
| SoftPay | Has demo | Keep as payment execution |
| SoftLedger | Has demo | Emphasize as distinct ledger/proof/recon engine |
| SoftMint | Has demo (near IEUM) | Explicitly separate from IEUM. IEUM = case study only |
| SoftRouter | Has demo | Keep as route planning (no broadcast) |
| SoftAgent | Has demo | Keep as orchestration |
| SoftPG | Has demo | Keep as commerce/billing gateway |
| NEXPORT | Listed, limited detail | Add short sandbox-stage description |
| OnPay | Listed under Minimum Labs on the Hub | Independent merchant operations with optional SoftPay integration. A workflow reference does not change its catalog placement. |
| Stamana, SoftAsset, SoftField, SoftArchive, SoftPoint, SoftFin | Have demos | Keep as listed; no public minikwave core repos |

## Suggested BWL Hub Text Adjustments (draft)

Use the wording in [softblock-product-blurbs.md](./softblock-product-blurbs.md) and the flow notes in [softblock-flow-notes.md](./softblock-flow-notes.md).

## Completeness Assessment (public view)

**Relatively complete for public demonstration**
- SoftPay (execution demo + independent x402 check)
- Verification layer (verification-core + receipt-lab)
- SoftAgent-style flow examples

**Present on Hub but limited public code/docs in minikwave**
- SoftMint, SoftRouter, SoftLedger (core), SoftPG, NEXPORT, OnPay, Stamana, SoftAsset, etc.

**Next incremental steps (no core rewrite)**
1. Keep product blurbs and flow notes accurate and boundary-clear.
2. Explicitly note IEUM as case study, not product.
3. Keep all public tools as optional, independent verifiers.
4. Follow [softblock-p0-priorities.md](./softblock-p0-priorities.md) for what can be done without live credentials.

See also: [softpay-receipt-patterns.md](./softpay-receipt-patterns.md)
