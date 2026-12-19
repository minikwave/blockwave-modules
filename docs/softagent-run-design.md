# SoftAgent Run Table Design

Detailed independent sketch for a Run table that follows the SoftAgent flow.

## Core Principles
- Amount is always a decimal-string (stored elsewhere or referenced).
- Evidence is public refs only (`evidence_refs` jsonb).
- SoftAgent / SoftPay core is not a required dependency.
- Deployed on Railway, durable store on Aiven Postgres.

## Status Lifecycle
```
pending → planning → awaiting_approval → executing → verifying → completed
                                                              ↓
                                                           failed
                                                              ↓
                                                      needs_attention
                                                              ↓
                                                         recovering
```

## Key Fields
| Field | Purpose |
|-------|---------|
| `id` | Unique run identifier |
| `parent_run_id` | Supports recovery or nested runs |
| `intent` / `plan_summary` | Captures Intent → Plan |
| `approval_id` | Links to Approval (public ref) |
| `status` | Current lifecycle stage |
| `decision_status` | Final verification result (PASSED / FAILED / NEEDS_ATTENTION) |
| `narrative` | Human-readable explanation |
| `evidence_refs` | Public evidence only |
| `error_code` / `error_message` | Failure details |

## Related Tables
- `approvals` — see softagent-approval-budget.sql
- `decision_traces` — optional detailed trace with embedding
- `run_events` — optional TimescaleDB hypertable for fine-grained events

## Notes
This is a sketch for public documentation and independent implementations.  
Actual SoftAgent may have additional internal fields.
