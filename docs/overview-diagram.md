# Soft* High-Level Overview

```mermaid
graph TD
  A[Intent] --> B[Plan]
  B --> C[Policy]
  C --> D[Approval]
  D --> E[Execute via SoftPay]
  E --> F[Verify]
  F --> G[DecisionTrace]
  G --> H[Recover if needed]

  E -.->|rcpt_ public ref| F
  F -.->|PASSED / FAILED| G

  subgraph Open Source
    V[verification-core]
    X[x402-evidence-check]
  end

  F --> V
  F --> X
```

SoftAgent decides. SoftPay executes. Open-source tools verify externally.  
All evidence is public refs only. Amount is string.
