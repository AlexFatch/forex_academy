# Forex Academy — API Design

This is an initial contract direction, not a claim that listed endpoints exist. OpenAPI is the API contract and must reflect tested behavior.

## Conventions

- Prefix product endpoints with `/api/v1/`.
- Use JSON, consistent validation errors, pagination for collections, timezone-aware ISO-8601 timestamps, and explicit permission checks.
- JWT authentication and account lifecycle are Academy-local. Token expiry/rotation/revocation, MFA, account recovery, and access policy require a security decision.
- Never expose secrets or provider credentials in API requests/responses/logs.

## Resource groups (planned)

- `/auth/`, `/users/`, `/instructors/`: local identity, profile and role-controlled operations.
- `/courses/`, `/modules/`, `/lessons/`, `/enrolments/`, `/progress/`: catalog, content, enrolment and learning progress.
- `/tutor/`: approved-source tutoring sessions, source references and feedback.
- `/assessments/`, `/attempts/`: published assessment versions, submissions and results.
- `/certificates/` and public verification endpoint: authorized learner certificates and privacy-limited verification.
- `/simulator/accounts/`, `/simulator/orders/`, `/simulator/positions/`: virtual-only state and actions, with explicit simulation disclosure.
- `/community/`, `/reports/`, `/moderation/`: discussions and permission-controlled moderation.
- `/mentors/`, `/bookings/`: mentor discovery and booking lifecycle.
- `/subscriptions/`, `/payments/`: product-local entitlement and provider-neutral payment status.

## Contract rules

Enforce instructor/student/moderator permissions server-side. Tutor responses should expose approved source references and limitations. Assessment and certificate responses should include relevant version/status. Simulator APIs must be incapable of submitting real-money orders. Payment callbacks must be authenticated, idempotent, and reconciled before changing entitlement; exact mechanism depends on the selected provider.

Endpoint schemas, role matrix, course access policy, assessment semantics, public certificate fields, simulator lifecycle, moderation actions, booking policy, subscription states, pagination/filtering, error codes, and rate limits remain unresolved. Add API and permission tests as contracts are implemented.
