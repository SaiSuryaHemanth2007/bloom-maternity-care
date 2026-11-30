# High-Level Design (HLD)

**Product:** Bloom Maternity Care
**Status:** Proposed concept; not approved for clinical use
**Audience:** Product, engineering, clinical, security, and operations teams
**Last updated:** 2026-12-01

## 1. Purpose

Design a multilingual, cross-platform maternity and postpartum care service that connects a patient-facing experience with a separately authenticated care-team workspace. The service should improve access to routine information, appointment coordination, patient-controlled records, and human follow-up without presenting itself as emergency care or replacing clinicians.

## 2. Goals and non-goals

### Goals

- One Flutter patient client targeting Android, iOS, web, and tablet-sized layouts, with adaptive interfaces and shared product logic.
- A separate responsive web portal for care-team users, with its own staff-only routes and workflows.
- Separate role-based staff portal for nurses, clinicians, and authorized coordinators.
- Appointment availability, booking, reminders, and transparent request status.
- Patient-controlled pregnancy profile, care plan, document wallet, and visit summary.
- Optional daily wellness, mood, postpartum, and clinician-configured measurement workflows.
- Multilingual, source-cited educational assistant with conservative human escalation.
- Low-bandwidth access to essential saved information and contacts.
- Privacy-first data handling, auditable access, and a compassionate pregnancy-status transition.

### Non-goals for the initial release

- Autonomous diagnosis, treatment recommendations, medication dosing, or risk prediction.
- Continuous fetal or maternal monitoring.
- Guaranteeing appointment wait times, blood availability, or emergency-service dispatch.
- Automatic interpretation of scans or unverified OCR output as clinical fact.
- Open, unmoderated medical forums.

## 3. System context

See the detailed visual flow in [`system-flow.html`](system-flow.html) and its source [`system-flow.md`](system-flow.md).

```mermaid
flowchart LR
  P[Patient<br/>Android · iOS · Web · Tablet] --> FA[Flutter patient app]
  C[Care team<br/>Web · Tablet] --> WP[Next.js staff portal]
  FA -->|HTTPS · versioned API| API[NestJS modular API]
  WP -->|HTTPS · versioned API| API
  API --> AUTH[Identity · roles · consent]
  API --> CARE[Pregnancy · appointments · requests · care plans]
  API --> WALLET[Records · uploads · summaries]
  API --> AI[AI gateway<br/>safety route → approved RAG]
  API --> DB[(PostgreSQL)]
  API --> OBJ[(Private object storage)]
  API --> JOB[Background jobs]
  JOB --> MSG[Push · SMS · email providers]
  API --> VID[Managed video provider]
  API --> HOSP[Hospital / lab adapters<br/>later, when supported]
  FA --> TEL[Explicit phone-dialer handoff<br/>verified local contact directory]
```

The patient app is cross-platform; the staff portal is a separate responsive application optimized for staff workflows. Both share the API contract, authorization service, data model, and design principles. The backend starts as a modular monolith; external providers are accessed through backend adapters. No provider secret is shipped to either client.

## 4. User roles and trust boundaries

| Role | Intended access |
|---|---|
| Patient | Own profile, consent, appointments, care plan, own uploads, and optional logs |
| Nurse / clinician | Only assigned patients and tasks, within granted role and consent |
| Care coordinator | Scheduling and logistics data required for assigned duties |
| Administrator | Operational configuration; clinical record access only when explicitly justified and audited |
| Support staff | Account support metadata only; no routine access to clinical content |

Role-based authorization is enforced server-side for every request. UI visibility is not an access-control boundary. Consent, role, assignment, and purpose of access should be checked and logged.

## 5. Main capabilities and components

1. **Patient client:** pregnancy timeline, appointments, daily care, optional mood and measurement logs, health wallet, assistant, emergency contacts, postpartum and sensitive notification controls.
2. **Care-team portal:** assigned request queue, appointment slots, secure communication, reviewed document sharing, care-plan updates, and audit history.
3. **Identity and consent:** authentication integration, role membership, patient sharing preferences, consent records, revocation, and session management.
4. **Care coordination:** pregnancy episode, clinician-confirmed dates, availability, appointment booking, call requests, care plans, reminders, and visit preparation.
5. **Health wallet:** private file upload/download, metadata, optional OCR draft, patient correction, clinician-visible export, and retention controls.
6. **Clinical content and AI gateway:** versioned approved content, safety triage before generation, retrieval, constrained response, citations, and human handoff.
7. **Notification and job processing:** push/SMS adapters, retries, scheduled reminders, and delivery status. A notification never implies that emergency help has been dispatched.
8. **Audit and operations:** access audit, consent events, service health, support workflow, and incident response.

## 6. Important workflows

### Login and role routing

The patient client and care-team portal redirect to an OpenID Connect (OIDC) identity provider. The patient uses the configured patient sign-in method; staff accounts require stronger authentication such as MFA. The client receives a short-lived access token through the supported secure flow. Every API request validates the token and then checks current server-side role, organization, patient assignment, consent, and resource ownership. The server returns only the data authorized for that request. A staff role is never granted merely because a user selects “care team” in the UI.

### Appointment booking

The patient requests current availability; the API returns clinic-maintained slots and visit options. Booking is confirmed transactionally, with duplicate submission protection. The service sends confirmation only after persistence succeeds. Queue estimates are advisory and delays can occur.

### Care-team request

The patient selects a non-emergency request type and channel. The request is assigned to a staffed queue, acknowledged, and given a response expectation. After-hours behavior and escalation owner must be defined before launch. Urgent symptoms route to locally approved urgent-care guidance before entering the routine queue.

### Health wallet

The client requests an upload authorization, uploads through a short-lived URL, and receives a scan/validation result. OCR output is explicitly marked as a draft until the patient confirms it. Sharing with care staff requires authorization and is audited.

### AI assistant

Safety triage runs before the language model. Routine questions retrieve clinician-approved, region- and language-tagged content. The response is constrained to retrieved passages and presents source links/review dates. Unsupported or concerning questions result in a human handoff or urgent-care action, not an invented answer.

### Hospital and laboratory connection

The initial release uses a patient-controlled wallet: the patient uploads a document or exports a visit summary and chooses whether to share it. Later integrations require an agreed provider interface, partner onboarding, patient consent, identity matching, format validation, error handling, and support ownership. In India, evaluate the current ABDM FHIR implementation guide and conformance requirements. Do not imply that a hospital record is synchronized until the integration confirms it.

### Emergency and support numbers

Maintain a region-configured contact directory, not a hard-coded global number. Each entry has a jurisdiction, use case, telephone value, official source, verification owner/date, and next review date. The app can show a verified offline number and open the device dialer after a user action; it must not claim to dispatch help or share location automatically. For an India rollout, government sources identify 112 for ERSS and 14416 for Tele-MANAS; confirm current availability, explain each service's scope, and keep mental-health support distinct from emergency dispatch.

## 7. Data and integrations

- **PostgreSQL:** transactional app records, consent, bookings, care requests, logs, knowledge metadata, and audit events.
- **Object storage:** encrypted private documents; no public buckets; short-lived access URLs.
- **Vector retrieval:** initially PostgreSQL with pgvector if scale and quality are sufficient.
- **Queue/worker:** reminders, upload scanning, OCR drafts, retries, retention and deletion tasks.
- **Push/SMS:** FCM/APNs and a region-approved SMS provider through server-side adapters.
- **Video:** managed provider; short-lived room credentials issued only after authorization.
- **Health-record exchange:** consider ABDM FHIR profiles only after product, security, consent, and partner conformance work.

## 8. Security, privacy, and clinical safety

- Collect the minimum data needed; segregate secrets from source control.
- Encrypt in transit and at rest; use managed keys and secret storage in deployment.
- Enforce tenant/role/assignment checks server-side; audit staff access and data exports.
- Support patient consent review, revocation, data correction, export, retention, and deletion workflows.
- No targeted advertising or sale of reproductive-health data is a proposed product commitment.
- SOS and local essential instructions must not depend on AI or network access.
- Do not infer patient risk from sentiment, wearables, OCR, or an unvalidated model.
- Condition tracking stores user-entered values and only uses clinician-configured plans; it is not continuous monitoring.
- Clinical content and escalation rules require a named local clinical owner and review cadence.

## 9. Availability and operations

- Design for intermittent connectivity: cache only necessary, consented, low-risk content; queue only safe non-urgent actions.
- Make critical actions and booking outcomes explicit; show pending/failure state rather than a success-shaped fallback.
- Use retries with idempotency for notifications and appointment creation.
- Monitor API health, queue depth, delivery failures, file processing, and AI citation/abstention rates without logging unnecessary clinical text.
- Establish staffed hours, service ownership, escalation runbooks, backup/restore objectives, and incident response before pilot.

## 10. Delivery phases

1. **Foundations:** user research, clinical ownership, identity/consent, pregnancy timeline, appointments, staff queue, secure files, offline emergency contacts.
2. **Supported care:** secure messaging/video, locally reviewed content, mood support, postpartum flows, clinician-governed measurements, multilingual RAG pilot.
3. **Validated integrations:** ABDM/hospital/lab integrations, OCR, devices, and any clinical decision support only after technical, clinical, privacy, and local regulatory review.

## 11. Open decisions

- Initial launch geography, care providers, staffing hours, response-time commitments, and emergency contact directory.
- Authentication, hosting region, retention schedule, and file/video providers.
- Supported languages and who clinically reviews each translation.
- Whether a capability is general wellness or regulated medical-device software in each target market.
- Document licensing and permissions for any knowledge-base ingestion.
