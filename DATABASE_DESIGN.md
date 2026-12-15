# Forex Academy — Database Design

This is a conceptual schema, not a migration specification. Store all records in the Academy-owned PostgreSQL database. Final fields, retention, and constraints require decisions in `DECISIONS.md` before implementation.

## Candidate entities

- **User / Role / InstructorProfile / StudentProfile:** Academy-local identities, role assignments, and profile metadata. No Intelligence identity sharing.
- **Course / CourseVersion / Module / Lesson:** structured, ordered learning content with draft/review/published status, author, version, and timestamps.
- **Enrolment / LessonProgress:** student, course/version, access source, lifecycle, completion state and timestamps. Define version migration behavior before changing published courses.
- **KnowledgeSource / SourceVersion / TutorSession / TutorTurn / SourceReference:** approved educational material, its version and provenance, tutoring exchanges, and which source versions informed responses. Avoid retaining unnecessary sensitive content.
- **Quiz / Assessment / Question / AssessmentVersion / Attempt / Answer / Result:** versioned questions and scoring rules, student attempts, submitted answers, result and feedback. Define access and retake rules.
- **Certificate / CertificateEvent:** recipient, course/version, issue time, public verification identifier/status, and append-only issue/revoke/correction evidence. Avoid exposing private learner data through public verification.
- **VirtualAccount / VirtualLedgerEntry / SimulatedOrder / SimulatedFill / VirtualPosition:** virtual-only balance and trading state. Ledger entries should be auditable; no real broker account or money fields/links.
- **Discussion / Reply / Report / ModerationAction:** community content, reports, moderator action, actor, reason, and timestamps.
- **MentorProfile / Availability / Booking / SessionEvent:** mentor availability, learner booking, status, time zone, and lifecycle events.
- **Subscription / Entitlement / PaymentEvent:** product-local access state and provider-neutral event/reference data once payment policy is decided; do not store card credentials.

## Integrity and access

Use foreign keys and constraints for ownership and course/content relationships. Enforce role and object access in application services and querysets, not by trusting client-supplied IDs. Use timezone-aware timestamps. Keep auditable status/event history for certificates, moderation, subscriptions, bookings, and simulator ledger changes. Ensure public certificate lookup reveals only approved verification fields.

## Open schema decisions

Course version migration, progress completion semantics, tutor data retention, assessment randomization/scoring/retakes, certificate eligibility and revocation, simulator precision/pricing/reset/fill policy, moderation retention/appeals, booking cancellation, subscription grace/refund/chargeback behavior, and payment event reconciliation are not yet decided.
