# Architecture overview

## Proposed shape

- Flutter patient client for Android and iOS, with responsive web support.
- Next.js care-team portal for web, tablet, and desktop.
- NestJS API as a modular monolith.
- PostgreSQL for application records and audit events.
- Private object storage for patient-authorized documents.
- Background jobs for reminders, retries, and document processing.
- Managed push, SMS, and video providers behind backend integrations.
- Server-side AI gateway for safety triage, approved-content retrieval, citations, and handoff.

## Core backend modules

Identity and roles; consent; pregnancy profiles and timelines; appointments; clinician-authored care plans; optional measurements; health wallet; messaging and call requests; notifications; approved knowledge content; AI gateway; audit.

## AI request flow

1. Apply reviewed emergency and safety-routing rules before generation.
2. Retrieve relevant, versioned, clinician-approved passages.
3. Generate a constrained informational response with citations.
4. Validate the response and offer clinician escalation if unsupported or uncertain.

Do not use AI to diagnose, prescribe, set care thresholds, or delay urgent care.

## Data principles

Minimize collection; encrypt data in transit and at rest; enforce role-based access; audit staff access; support consent withdrawal, export, retention, and deletion. Keep real patient data out of source control and development fixtures.
