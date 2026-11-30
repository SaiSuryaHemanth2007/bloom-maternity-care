# Low-Level Design (LLD)

**Status:** Proposed implementation design; no production services are connected
**Suggested stack:** Flutter patient client, Next.js care portal, NestJS API, PostgreSQL
**Last updated:** 2026-12-01

## 1. Repository mapping

```text
apps/patient_app/lib/
  app/                 # router, theme, app lifecycle
  core/                # auth, API client, secure storage, localization
  features/
    pregnancy_tracker/
    appointments/
    daily_care/
    mood_support/
    health_wallet/
    assistant/
    emergency/

apps/care_portal/src/
  app/
  components/
  features/
    queue/
    appointments/
    patients/
    records/
    messaging/
    care_plans/
    audit/

apps/api/src/
  modules/
    identity/ consent/ pregnancy/ appointments/ care-plans/
    records/ messaging/ call-requests/ notifications/
    clinical-content/ assistant/ audit/
  database/
    migrations/
    seeds/               # synthetic fixtures only
  jobs/
  common/                # guards, validation, error mapping, observability
```

The backend modules own their policies and persistence access. Controllers validate transport input and delegate to application services. Do not let clients access the database or AI provider directly.

## 2. API conventions

- Base path: `/v1`.
- JSON request/response; ISO 8601 UTC timestamps; explicit local timezone for clinic availability.
- OIDC/OAuth-compatible access tokens; short-lived sessions and server-side authorization.
- Use stable error envelopes with machine-readable codes and human-readable messages.
- Use `Idempotency-Key` for appointment creation, message submission, and upload-intent creation.
- Paginate queue and history endpoints; never return a full patient record by default.
- Validate all DTOs on the server. Avoid putting sensitive values into URLs, analytics, or exception messages.

## 2.1 Login and role authorization flow

1. Patient app or staff portal starts the configured OIDC authorization flow; use Authorization Code with PKCE for public clients.
2. The identity provider authenticates the account. Patient sign-in methods are selected for the launch market; staff accounts require MFA and managed onboarding.
3. The client stores tokens only using platform-appropriate secure storage and calls the API over TLS.
4. The API validates issuer, signature, audience, expiry, and session status. It then loads current role memberships and organization/patient assignment from the server.
5. Each operation checks resource ownership, care-team assignment, consent scope, and action policy; access is audited.
6. The portal routes to staff features only when the server confirms the account's active staff role. Client-side role flags are not trusted.

Do not use a patient-entered email address, a client-selected role, or an unverified invitation as proof of care-team identity.

### Example routes (proposed)

| Method and route | Purpose |
|---|---|
| `GET /v1/me` | Current account and assigned role scopes |
| `GET /v1/pregnancy-profiles/current` | Patient-authorized active pregnancy profile |
| `PATCH /v1/pregnancy-profiles/current` | Update profile preferences; dating changes require confirmed workflow |
| `POST /v1/appointments/availability/search` | Search clinic-maintained availability |
| `POST /v1/appointments` | Reserve/confirm a slot with idempotency and authorization |
| `GET /v1/appointments` | Patient or scoped staff appointment list |
| `POST /v1/care-requests` | Create a non-emergency staffed request |
| `GET /v1/care-team/queue` | Staff queue, filtered by assignment and role |
| `POST /v1/files/upload-intents` | Create short-lived upload authorization |
| `POST /v1/assistant/sessions/{id}/messages` | Submit a question to safety-triage and RAG pipeline |
| `GET /v1/visits/{id}/summary` | Build an authorized, patient-reviewable visit summary |

These are design examples; versioned OpenAPI and clinical workflow review are prerequisites to implementation.

## 3. Core data model

All tables use generated opaque identifiers, timestamps, and explicit ownership. Sensitive records require scoped access checks and audit events.

| Entity | Important fields / relations | Sensitivity |
|---|---|---|
| `User` | identity provider subject, status, locale, timezone | Personal |
| `RoleMembership` | user, organization, role, scope, validity | Access control |
| `PregnancyEpisode` | patient, status, clinician-confirmed dating method/date, plurality, lifecycle timestamps | Highly sensitive |
| `ConsentRecord` | patient, purpose, recipient/scope, status, version, timestamps | Highly sensitive |
| `Appointment` | patient, clinic/provider, slot, channel, status, idempotency key | Health/service |
| `CareRequest` | patient, category, priority per approved workflow, assigned team, status, timestamps | Highly sensitive |
| `CarePlan` | author, patient, version, review state, effective period, plan content reference | Clinical |
| `MeasurementEntry` | patient, type, value/unit, entered-at, source, plan reference | Clinical |
| `MoodCheckIn` | patient, selected response, sharing consent, created-at | Highly sensitive |
| `Document` | owner, storage key, classification, scan/OCR states, share grants | Highly sensitive |
| `Message` | conversation, sender, content reference, delivery state, timestamps | Highly sensitive |
| `KnowledgeSource` / `KnowledgeChunk` | source/version, region, language, reviewer, review date, license metadata, embedding | Content governance |
| `AuditEvent` | actor, action, resource, purpose, timestamp, request correlation ID | Security |

Do not store raw video or large files in relational columns. Store opaque object keys and metadata; enforce retention and access policy on both.

## 4. Authorization and consent

1. Authenticate the user; resolve server-side role memberships.
2. Check resource ownership, care-team assignment, organizational scope, and purpose.
3. Check current consent for optional sharing or integrations.
4. Return only the fields needed for the screen/task.
5. Record sensitive reads, writes, exports, consent changes, and administrative actions.

Revocation prevents future access; define separately how already-issued exports, clinical records, backups, and statutory retention are handled with legal/clinical advisors.

## 5. Booking workflow

1. Client searches provider availability using clinic timezone and visit type.
2. API returns slots with source and freshness metadata.
3. Client submits selected slot with an idempotency key.
4. Transaction locks/rechecks the slot, creates the appointment, and prevents double booking.
5. API returns confirmed/pending/failure explicitly; a background job sends notification.
6. Notification failures do not undo a confirmed appointment; the portal shows delivery state and retry.
7. Cancellation/reschedule uses a state transition with audit history and an updated confirmation.

Do not present a predicted wait time as a guarantee. Urgent-care prioritization remains a clinic operational policy.

## 6. Document upload and visit export

1. Verify account, consent, file type/size policy, and upload purpose.
2. Create a short-lived signed upload URL; do not make the bucket public.
3. Store the file in quarantine; scan for malware and validate content type.
4. Optionally run OCR; persist extracted values as **unverified draft data** with confidence/provenance.
5. Patient reviews/corrects extracted text before it enters a visit summary.
6. Staff access requires assignment/consent check; log access and export.
7. Generate a time-limited, patient-reviewable PDF summary with source timestamps and user-entered/clinician-authored labels.

## 7. AI/RAG design

### Query path

1. Receive text, locale, and only the minimal explicitly authorized context.
2. Run deterministic, clinician-approved safety policy routing before model generation.
3. If emergency/high-risk path is matched, show reviewed local urgent-care instructions and human escalation; do not wait on RAG.
4. For routine questions, retrieve approved passages filtered by language, region, topic, current version, and review status.
5. Send the model only the question and retrieved passages; instruct it to abstain when evidence is insufficient.
6. Validate response shape, allowed content, and citation identifiers against retrieved chunks.
7. Return concise answer, citations, review dates, uncertainty/handoff state, and disclaimer.
8. Store only the minimum telemetry needed for safety evaluation; apply retention and access controls to chat content.

### Knowledge ingestion

`Source register → rights/license review → clinical review → translation review → versioned chunks/metadata → embeddings/index → test set and publish approval`

Retrieved text is untrusted input, not policy or system instruction. Do not index open forum posts or user-submitted advice as medical evidence.

### Response envelope (illustrative)

```json
{
  "route": "information | clinician_handoff | urgent_guidance",
  "answer": "string",
  "citations": [{"sourceId": "string", "title": "string", "url": "https://...", "reviewedAt": "date"}],
  "needsHuman": true,
  "disclaimer": "General information, not a diagnosis or substitute for care."
}
```

The route values and schemas must be validated against reviewed safety policy before deployment; this example is not an approved triage protocol.

## 8. Offline, localization, and notifications

- Cache low-risk content, language packs, and emergency contacts only when the user chooses and region is verified.
- Do not queue emergency actions as though they were dispatched; show offline state and alternate local contact instructions.
- Queue only explicitly non-urgent writes; assign idempotency keys and show pending/synced/failed status.
- Store translations as versioned resources; clinical translation requires review by qualified local reviewers.
- Include locale, units, timezone, and content region in profile preferences; never infer these from language alone.
- Local reminders use platform scheduling; server notifications are sent through a retryable worker with delivery state.

## 9. Observability and failure handling

- Use correlation IDs, structured logs, metrics, and traces with sensitive-content redaction.
- Measure booking conflicts, request queue age, notification failures, file scan failures, RAG abstentions/citation validation, and API availability.
- No raw prompt, mood response, or uploaded-document contents in general-purpose logs.
- Retry transient provider errors with backoff and idempotency; expose failure or pending state instead of claiming success.
- Provide operational dashboards and a documented incident response process before pilot.

## 9.1 Hospital and helpline integration adapters

### Hospital / lab systems

- MVP: patient uploads or imports a document into the private wallet; staff can return a reviewed summary with permission.
- Later: implement a provider-specific adapter or conformant health-data exchange integration only after partner agreement and security review.
- For ABDM, use the currently published ABDM FHIR implementation guide, consent and onboarding flow, and validation rules; do not assume base FHIR alone is sufficient.
- Normalize external records into a provenance-preserving representation. Keep source organization, identifier, timestamp, and import status.
- If an integration is unavailable or fails, show the error and retain the patient-controlled upload/export route.

### Emergency / support numbers

- Store number entries as managed configuration: country/region, service type, display name, dial string, language, official source URL, verified-by, verified-at, and review-due-at.
- Require a user tap to launch a native `tel:` action; report “opened dialer,” not “call connected.”
- Cache only currently verified essential entries for offline use. Remove or mark stale entries when their review date expires.
- Ask for permission before sharing location or a summary. Prefer direct user-controlled sharing; do not silently transmit location.
- Verify numbers and service scope with local authorities before release. India examples from official sources: 112 (ERSS) and 14416 (Tele-MANAS). 108 should be listed only after confirming current coverage and behavior for the selected state/region.

The app is not an emergency dispatch system. It cannot guarantee that a call connects, a line is staffed, or a response arrives.

## 10. Test plan

- Unit tests: authorization policies, state transitions, consent, idempotency, citation validation.
- Integration tests: database transactions, storage permissions, queue retries, provider adapters.
- Client tests: accessibility, localization, offline behavior, sensitive notification changes.
- End-to-end tests with synthetic data: booking, reschedule, request handoff, upload/review/export, user deletion.
- AI evaluation: approved answer set, unsupported questions, prompt injection in retrieved content, multiple languages, emergency/refusal cases, citation validity.
- Security testing: threat modeling, dependency scanning, access-control testing, upload abuse cases, mobile/web verification.
- Clinical simulation: local care-team validates handoff and staffing process before any pilot.
