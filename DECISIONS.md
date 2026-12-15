# Forex Academy — Decisions and Open Questions

Record accepted requirements separately from unresolved choices. New decisions should include status, date, rationale, and affected documents. Do not silently make a product policy from an open item.

## Accepted requirements

- Independent product repository, backend, PostgreSQL database, authentication, credentials, and deployment.
- Python/Django/DRF modular monolith; React/TypeScript; Flutter; Redis/Celery; JWT; Docker; OpenAPI; automated tests and GitHub Actions; API prefix `/api/v1/`.
- Structured courses, modules, lessons, student/instructor accounts with role-based access, quizzes/assessments, and progress tracking.
- AI tutor grounded in approved educational knowledge sources.
- Certificates with verification.
- Virtual forex simulator with no real-money execution.
- Community discussions/moderation and mentorship/session bookings.
- Subscription/payment management.

## Unresolved decisions

- Roles beyond student/instructor (admin, moderator, support), verification/onboarding, permission matrix, account recovery, JWT lifetimes/revocation, MFA, and privacy requirements.
- Course authoring workflow, content formats/storage, publication/review, course version changes, enrolment prerequisites, access duration, and progress completion rules.
- Approved educational source selection, licensing, ingestion/review/versioning, tutor model/provider, citation UX, unsupported response behavior, retention/privacy, safety evaluation, and escalation.
- Assessment question formats, scoring, pass thresholds, retakes, randomization, time limits, feedback, accommodations, and integrity controls.
- Certificate eligibility, identifier format, public verification fields, revocation/correction and privacy policy.
- Simulator pricing source/licensing, supported instruments/order types, spread/slippage/fill rules, precision, virtual balance, reset policy, and historical replay.
- Community rules, moderation roles/actions, reporting, appeals, retention, and abuse handling.
- Mentor vetting, availability/time zones, booking duration, reschedule/cancel/no-show policy, communication channel, and compensation model.
- Zimbabwean/international payment providers, currencies, fees, settlement, tax/compliance, refunds, chargebacks, subscription tiers, grace periods, entitlements, and webhook/reconciliation behavior.
- Hosting, backup/restore, observability, content/data retention, deployment environments, and service-level targets.

## Implementation status

Starter files exist, but runtime, external integrations, and CI have not been verified. First work item: get the independent backend running and record the tested environment and results.
