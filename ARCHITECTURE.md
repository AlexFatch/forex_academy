# Forex Academy — Architecture

## System shape

Use an independently deployable modular monolith. Django/DRF is the API and domain boundary; PostgreSQL is its system of record; Redis supports Celery task brokering and appropriate ephemeral/cache work. React/TypeScript web and Flutter mobile clients consume the same versioned Academy API. OpenAPI describes the contract. No database, identity system, service, or deployment is shared with Forex Intelligence.

## Suggested module boundaries

- **Identity/access:** product-local users, student/instructor/admin roles and permissions, JWT lifecycle.
- **Catalog/content:** courses, modules, lessons, publication/versioning and instructor workflows.
- **Enrolment/progress:** access grants, enrolment, lesson completion and progress summaries.
- **Tutor/knowledge:** approved-source catalog/versioning, retrieval references, tutoring sessions and safety/feedback.
- **Assessment:** quizzes, questions, attempts, grading, feedback and completion rules.
- **Certificates:** issuance, unique verification references, status and revocation/correction history.
- **Simulator:** virtual accounts, balances, orders, fills, positions and performance using explicitly simulated execution only.
- **Community/moderation:** discussions, reports, moderation actions and audit records.
- **Mentorship:** mentor availability, booking lifecycle and session records.
- **Subscriptions/payments:** provider-neutral provider adapters, payment events and entitlements after commercial requirements are decided.

These are conceptual boundaries, not a requirement to create all apps in the first milestone. Keep modules in one backend deployment until measured needs justify extraction.

## Data and event flow

1. An instructor creates and reviews versioned course content; publication makes a defined version available.
2. A student enrols under an access/entitlement rule and records progress against content versions.
3. Tutor requests retrieve only approved knowledge sources; responses retain source/version references and disclose limitations.
4. Assessment attempts are recorded and scored under explicit rules. Completion may issue a certificate only when requirements are met.
5. Simulator commands update only virtual ledger state and use a documented simulated pricing/execution policy.
6. Community moderation and mentorship booking changes create auditable lifecycle events.
7. Payment provider events update product-local subscription entitlements through idempotent adapters; no card credentials are stored by the application.

## Trust and operations

Enforce roles and object-level permissions in the backend. Keep simulator endpoints and data isolated from any live trading or brokerage path. Preserve certificate and moderation audit history. Use approved content version identifiers for tutor provenance. Keep credentials in environment/secret management, never in source control.

Docker Compose is for development. Production hosting, backups, observability, scaling, content storage, identity hardening, provider selection, and retention are open operational decisions. Celery tasks must be idempotent and expose failure states.
