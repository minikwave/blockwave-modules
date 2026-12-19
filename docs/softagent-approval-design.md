# SoftAgent Approval Table Design

Detailed independent sketch for the Approval step in the SoftAgent flow.

## Core Principles
- Amount is always a decimal-string.
- Evidence and policy references are public refs only.
- SoftAgent / SoftPay core is not a required dependency.
- Stored on Aiven Postgres, used by Railway services.

## Status Lifecycle
```
pending → approved
         → rejected
         → expired
         → cancelled
```

## Key Fields
| Field | Purpose |
|-------|---------|
| `id` | Unique approval identifier |
| `run_id` | Links to the Run that requested it |
| `amount` / `currency` | Requested amount (decimal-string) |
| `status` | Current approval state |
| `requested_by` / `decided_by` | Who requested and who decided |
| `reason` | Human or policy explanation |
| `policy_refs` | Public references to applied policies |
| `expires_at` | Optional expiration for pending approvals |

## Relationship to Other Tables
- Linked from `runs.approval_id`
- Budget check typically happens before or during approval creation
- Decision outcome can influence Run status (`awaiting_approval` → `executing` or `failed`)

## Notes
This is a public sketch. Actual SoftAgent may include additional internal controls or audit fields.
