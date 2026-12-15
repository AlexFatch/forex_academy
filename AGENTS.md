# Agent Instructions — Forex Academy

This is the Forex Academy repository. Before coding, read `PROJECT_CONTEXT.md`, `DECISIONS.md`, `ARCHITECTURE.md`, and the relevant `DATABASE_DESIGN.md` and `API_DESIGN.md` sections. Follow `DEVELOPMENT_ROADMAP.md`; the immediate milestone is successful, verified backend startup, not broad feature implementation.

## Repository boundaries

- This repository is an independent product and Git repository. Never put Intelligence code here or connect to Intelligence's database, authentication, deployment, credentials, or runtime services.
- Keep the backend a modular Django/DRF monolith. Keep domain rules out of views and external providers behind adapters.
- Do not add secrets, invented credentials, or unverified integration claims.

## Learning and safety

- Serve AI tutoring from approved educational knowledge sources and identify the source basis. Do not silently let generated content override approved material.
- The virtual trading simulator is educational and must never submit real-money orders or imply connection to a live brokerage.
- Enforce student/instructor/admin capabilities server-side. Apply community moderation and auditable decisions.
- Keep learning progress, assessment, certificate, and entitlement state consistent and auditable.

## Engineering practice

- Expose versioned APIs under `/api/v1/` and keep OpenAPI documentation aligned with behavior.
- Add automated tests with domain changes, including access control, progress, assessment, simulator isolation, and certificate verification. Run relevant checks and report exact results; never claim a check was run when it was not.
- Update the product design documents and `DECISIONS.md` when accepted design choices or unresolved questions change.
