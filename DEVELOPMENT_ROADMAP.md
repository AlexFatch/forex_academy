# Forex Academy — Development Roadmap

## Phase 1 — Foundation (first milestone)

Run and verify the independent Django backend and PostgreSQL setup; migrations; Academy-local JWT auth and role foundations; health endpoint; versioned API and OpenAPI; Docker development workflow; baseline tests and CI. Record actual checks; do not infer runtime success from files.

## Phase 2 — Core features

Implement instructor/student roles, course/module/lesson authoring and publication, enrolment, and version-aware progress tracking.

## Phase 3 — Intelligence

Build approved knowledge-source management and an AI tutor that reports its source basis and limitations. Add versioned quizzes/assessments, attempts, scoring, feedback, and progress rules. Define evaluation and unsupported-answer behavior before provider integration.

## Phase 4 — Advanced

Implement virtual-only simulator ledger and execution policy; community discussions and moderation; mentorship profiles, availability, and bookings; certificate issuance/verification. Establish safety, privacy, and lifecycle policies first.

## Phase 5 — Interfaces

Build React/TypeScript web and Flutter Android/iOS clients against the versioned API. Keep student/instructor capabilities and simulator-only behavior clear in both.

## Phase 6 — Release

Complete automated domain/API/client tests, security/privacy review, operational monitoring/backups, deployment configuration, payment and subscription policy, provider integration tests, and release checks.

At each phase, add tests for implemented rules, update `DECISIONS.md`, and report checks actually run.
