# Infrastructure Principles

Soft* products and related open-source examples target the following only:

- **Railway** — application hosting, workers, and simple services
- **Aiven** — managed Postgres (and related data services)

## Notes
- No other cloud providers are assumed in examples or docs.
- SoftAgent durable stores (Approval, Run, Budget) use Postgres.
- Open-source tools themselves remain dependency-free where possible.
- Railway is suitable for SoftAgent API, Console, and Fairand-style services.
- Aiven Postgres is the preferred durable store for production-like environments.

This keeps the public materials aligned with the actual operating environment.
