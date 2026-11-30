# Architecture overview

## Cross-platform product shape

- One Flutter patient client targeting Android, iOS, web, and tablet-sized layouts; share feature/domain logic while adapting navigation and layout to each screen.
- A separate responsive Next.js care-team portal for web, tablet, and desktop. It is a different role-specific frontend, not a second patient app.
- NestJS API as a modular monolith.
- PostgreSQL for application records and audit events.
- Private object storage for patient-authorized documents.
- Background jobs for reminders, retries, and document processing.
- Managed push, SMS, and video providers behind backend integrations.
- Server-side AI gateway for safety triage, approved-content retrieval, citations, and handoff.

Both clients use the same versioned API contract. Cross-platform does not mean every platform has identical device capabilities: phone calls, push notifications, camera access, and offline behavior need platform-specific adapters and testing.

## Core backend modules

Identity and roles; consent; pregnancy profiles and timelines; appointments; clinician-authored care plans; optional measurements; health wallet; messaging and call requests; notifications; approved knowledge content; AI gateway; audit.

## AI request flow

1. Apply reviewed emergency and safety-routing rules before generation.
2. Retrieve relevant, versioned, clinician-approved passages.
3. Generate a constrained informational response with citations.
4. Validate the response and offer clinician escalation if unsupported or uncertain.

Do not use AI to diagnose, prescribe, set care thresholds, or delay urgent care.

## Hospital and helpline connections

- Start with a patient-controlled health wallet: upload records, review OCR drafts, and share/export a summary.
- Add hospital/lab integrations only when a provider offers a supported interface and the required partnership, consent, identity matching, conformance, and operational support are in place. For India, evaluate the current ABDM FHIR implementation guide.
- Keep a region-configured directory of emergency and support numbers with owner, source, locale, verification date, and review date. Cache verified essentials for offline access.
- The app can open the user's phone dialer using an explicit `tel:` action. It cannot claim an emergency call was placed or location was shared unless an integrated service confirms it.
- For an India deployment, 112 and Tele-MANAS 14416 may be listed from government sources; verify the destination and current availability before publishing. Do not treat a mental-health support line as an emergency dispatch service.

## Data principles

Minimize collection; encrypt data in transit and at rest; enforce role-based access; audit staff access; support consent withdrawal, export, retention, and deletion. Keep real patient data out of source control and development fixtures.
