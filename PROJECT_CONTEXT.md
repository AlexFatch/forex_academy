# Forex Academy — Project Context

## Product

An independent forex education product with structured courses, modules and lessons; student and instructor accounts with role-based access; an AI tutor grounded in approved educational knowledge sources; quizzes and assessments; progress tracking; certificates and verification; a virtual forex trading simulator with no real-money execution; community discussions and moderation; mentorship and session bookings; and subscription/payment management.

## Learning experience

Course structure and lesson completion should provide a clear learning path and traceable progress. Instructors manage educational content under explicit permissions. Quizzes and assessments should have defined scoring, attempt, feedback, and completion rules before implementation. Certificates need verifiable identifiers/status and a defined revocation/correction process.

The AI tutor uses approved educational sources. Source selection, update/version process, retrieval behavior, citation/display requirements, escalation for unsupported questions, model/provider, privacy, and evaluation standards remain unresolved. Do not fabricate authoritative educational material or claim tutor quality/integration before evaluation.

## Simulation and community

The simulator uses virtual balances/orders only. There is no real-money execution, broker connection, or live account linkage. Simulated pricing source, order types, reset policy, realism, and whether market data is licensed remain open decisions.

Community discussions require moderation, reporting, access rules, and auditable actions. Mentorship includes mentor profiles and session booking workflows; scheduling, time zones, cancellation, no-show, and communication policies remain to be decided.

## Commercial model

Support subscription and payment management through provider abstractions. Zimbabwean and international customer coverage/provider selection, currencies, taxes, fees, settlement, refunds, and entitlement/grace-period behavior are unresolved. Do not invent provider credentials or claim integrations work without testing.

## Clients and engineering

Independent Django REST Framework modular-monolith backend and PostgreSQL database; React/TypeScript web client; Flutter Android/iOS clients; Redis/Celery for background work; JWT authentication; Docker; OpenAPI; automated tests and GitHub Actions. API routes are versioned under `/api/v1/`. No backend, database, identity service, or deployment is shared with Forex Intelligence.

## Delivery status

Starter scaffolding exists, but successful runtime and CI execution are not yet established. The immediate milestone is to make and verify this product's backend run independently. Feature sequencing is in `DEVELOPMENT_ROADMAP.md`.
