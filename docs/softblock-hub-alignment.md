# SoftBlock Product Alignment (for BWL Hub)

This note prepares updates so BWL Hub SoftBlock section better matches actual products.  
Public minikwave repos are independent verification/examples only. They do not replace Soft* core.

## Important Distinctions
- **IEUM** is an application / collaboration case (with Danal Fintech / PayChain).  
  It is **not** SoftMint.
- **SoftMint** is a distinct product: digital-money issuance requests, approvals, and reserve operations.
- **SoftLedger** is a distinct product: matching transaction and settlement records, tracing discrepancies.
- **NEXPORT** is listed under SoftBlock on BWL Hub portfolio but has no public detail yet.

## Current Public minikwave Repos Related to SoftBlock

| Repo | What it actually is | SoftBlock product it supports | Completeness |
|------|---------------------|-------------------------------|--------------|
| blockwave-modules | Overview + schema sketches + docs | SoftAgent, SoftPay, SoftLedger (high-level) | Medium (docs) |
| x402-evidence-check | On-chain USDC settlement check + demo UI | SoftPay verification | High for its scope |
| verification-core | Deterministic evidence policy checks | SoftAgent / SoftPay verification layer | High |
| softagent-examples | Standalone flow demos | SoftAgent-style patterns | Medium |
| payment-evidence-spec | Minimal evidence schema | Cross-product evidence | Medium |
| receipt-lab | Policy comparison test suite | Verification policies | High |

No dedicated public repos exist yet for SoftMint, SoftRouter, SoftLedger core, SoftPG core, NEXPORT, etc.

## Products on BWL Hub SoftBlock That Need Clearer Separation

| Product | Current Hub status | Recommended clarification |
|---------|--------------------|---------------------------|
| SoftPay | Has demo | Keep as payment execution |
| SoftLedger | Has demo | Emphasize as distinct reconciliation / system-of-record |
| SoftMint | Has demo (currently linked near IEUM) | Explicitly separate from IEUM. IEUM = case study only |
| SoftRouter | Has demo | Keep as route planning |
| SoftAgent | Has demo | Keep as orchestration |
| SoftPG | Has demo | Keep as gateway connectivity |
| NEXPORT | Listed, no detail | Add short description or mark as upcoming |
| Stamana, SoftAsset, SoftField, SoftArchive, SoftPoint, SoftFin | Have demos | Keep as listed; no public minikwave core repos |

## Suggested BWL Hub Text Adjustments (draft)

**SoftMint**  
Tools for digital-money issuance requests, approvals, and reserve operations.  
IEUM is one collaboration case that uses related flows; it is not the product itself.

**SoftLedger**  
Tools for matching transaction and settlement records and tracing discrepancies.  
Independent of SoftPay execution. Can consume public receipt refs.

**NEXPORT**  
Listed under SoftBlock. Public description pending.

## Completeness Assessment (public view)

**Relatively complete for public demonstration**
- SoftPay (execution demo + independent x402 check)
- Verification layer (verification-core + receipt-lab)
- SoftAgent-style flow examples

**Present on Hub but limited public code/docs in minikwave**
- SoftMint, SoftRouter, SoftLedger (core), SoftPG, NEXPORT, Stamana, SoftAsset, etc.

**Next incremental steps (no core rewrite)**
1. Add short, accurate product blurbs to blockwave-modules for SoftMint, SoftLedger, SoftRouter.
2. Explicitly note IEUM as case study, not product.
3. Keep all public tools as optional, independent verifiers.

See also: [softpay-receipt-patterns.md](./softpay-receipt-patterns.md)
