# Bloom end-to-end system flow

This is the plain-language learning map for the system. For the visual version, open [system-flow.html](system-flow.html). This is a proposed design; the GitHub repository currently contains prototypes and docs, not a working application.

## 1. What “cross-platform” means here

- **Patient app:** one Flutter product targeting Android, iOS, web, and tablet-sized layouts. Shared product logic and API client; layouts and device integrations adapt to each platform.
- **Care-team portal:** a separate responsive Next.js web app for nurses, doctors, and coordinators. Staff workflows differ enough from patient tasks to justify a dedicated interface.
- **Shared backend:** both frontends use the same authenticated, versioned API contract. Data and permissions are enforced server-side.

So the product is cross-platform, but it is not one identical UI codebase for every role. Flutter can target multiple platforms; web and native capabilities still need platform-specific testing.

## 2. System map

```mermaid
flowchart TB
  subgraph PEOPLE[People]
    P[Pregnant or postpartum user]
    N[Nurse / clinician / coordinator]
  end
  subgraph CLIENTS[Separate role-specific frontends]
    PA[Flutter patient app<br/>Android · iOS · Web · Tablet]
    CP[Next.js care-team portal<br/>Web · Tablet · Desktop]
  end
  subgraph TRUST[Identity and API trust boundary]
    IDP[OIDC identity provider<br/>patient sign-in · staff MFA]
    API[NestJS API<br/>token validation · role · assignment · consent checks]
  end
  subgraph DOMAINS[Backend modules]
    PROFILE[Pregnancy profile · timeline]
    BOOK[Appointments · availability]
    CARE[Care plan · requests · messages]
    WALLET[Health wallet · summaries]
    AI[AI gateway<br/>safety route → RAG → citations]
    CONTACT[Verified contact directory]
    AUDIT[Audit · notification jobs]
  end
  subgraph DATA[Private data services]
    DB[(PostgreSQL)]
    FILES[(Private encrypted object storage)]
    QUEUE[Background job queue]
    VEC[(Approved content index)]
  end
  subgraph INTEGRATIONS[External integrations, only when configured]
    HOSP[Hospital / lab / ABDM FHIR]
    PUSH[Push · SMS provider]
    VIDEO[Managed video provider]
    LLM[AI model provider]
  end
  P --> PA
  N --> CP
  PA --> IDP
  CP --> IDP
  IDP -->|short-lived identity token| PA
  IDP -->|short-lived identity token| CP
  PA -->|HTTPS API| API
  CP -->|HTTPS API| API
  API --> PROFILE
  API --> BOOK
  API --> CARE
  API --> WALLET
  API --> AI
  API --> CONTACT
  API --> AUDIT
  PROFILE --> DB
  BOOK --> DB
  CARE --> DB
  WALLET --> DB
  WALLET --> FILES
  AI --> VEC
  AI --> LLM
  AUDIT --> QUEUE
  QUEUE --> PUSH
  CARE --> VIDEO
  WALLET -. approved integration later .-> HOSP
```

## 3. Login: how a patient and care-team member get different access

```mermaid
sequenceDiagram
  actor Person
  participant App as Flutter app or staff portal
  participant IdP as OIDC identity provider
  participant API as Bloom API
  participant AuthZ as Role / assignment / consent policy
  participant DB as Application database
  Person->>App: Choose sign in
  App->>IdP: Start secure OIDC login (Authorization Code + PKCE)
  IdP->>Person: Authenticate account (staff also completes MFA)
  IdP-->>App: Return short-lived token
  App->>API: HTTPS request + access token
  API->>API: Validate signature, issuer, audience, expiry
  API->>AuthZ: Resolve current server-side role and scope
  AuthZ->>DB: Check membership, assignment, consent, ownership
  DB-->>API: Authorized scope only
  API-->>App: Role-scoped response
  App-->>Person: Show patient or staff workspace
```

The UI never grants a role. A staff account must be created or invited through an approved organization process. Every API action repeats authorization checks; a previously valid login does not mean every record is accessible.

## 4. Typical appointment and care-team conversation

1. Patient signs in, reviews clinic availability, and selects a visit type and slot.
2. API checks the clinic's current slot in a transaction and creates a booking once; duplicate submissions use an idempotency key.
3. Patient sees **confirmed**, **pending**, or **failed**—never a success message before the booking is saved.
4. Reminder job sends a push/SMS notification. Delivery failures remain visible to the service; they do not erase a confirmed booking.
5. Patient may create a non-emergency call/chat request. Staff see it only in their assigned queue and only within authorized scope.
6. Nurse/clinician responds by secure message, phone, or managed video. The service displays staffed hours and expected response time.
7. Urgent symptoms bypass the routine queue and follow a local clinician-approved urgent-care path.

## 5. AI assistant route

```text
Question → server-side safety policy check
   ├─ urgent / uncertain → reviewed urgent guidance + human / emergency contact route
   └─ routine → retrieve approved passages → generate constrained answer
                      → validate citations → answer + sources + handoff option
```

The model does not set triage thresholds, diagnose, prescribe, or determine emergency services. The same source/version/reviewer metadata shown in `references.md` should be attached to knowledge-base items. If the retrieval is weak or citations fail validation, abstain and offer a human contact route.

## 6. Connecting hospitals and labs

### Start without direct integration

- Let the patient upload a scan, lab report, or prescription to the private health wallet.
- Mark OCR as an **unverified draft**; let the patient correct it.
- Generate a compact visit summary that the patient reviews and chooses to share.
- Keep clinic booking and staff workflows usable even when a hospital has no API.

### Add integrations later

1. Identify a hospital/lab partner and confirm its supported API, test environment, contracts, operational owner, and data-processing terms.
2. Agree on identity matching, consent, minimum data, access scopes, record provenance, error handling, and support.
3. Implement an adapter. For India, evaluate the current ABDM FHIR Implementation Guide; base FHIR alone is not proof of ABDM conformance.
4. Test with synthetic records, validate schemas and consent flows, and run partner acceptance testing.
5. Show a record as synchronized only after the external system confirms success. Keep upload/export fallback for outages.

The app must not claim “hospital connected” just because a hospital name is saved in a profile.

## 7. Emergency and helpline numbers

- Maintain a **region-configured directory**, not a single hard-coded global list. Store the jurisdiction, service type, dial string, official source, verification owner/date, supported language, and next review date.
- Cache recently verified essential contacts for offline access.
- When a user taps a number, open the device dialer using an explicit phone action. The app can report that it opened the dialer, not that someone answered or help was dispatched.
- Ask for permission before sharing location or a medical summary. Never silently send either.
- Verify each number with local authorities and test availability before launch.
- **India examples:** 112 is the Government of India's ERSS number. Tele-MANAS 14416 is a mental-health support service, not emergency dispatch. Ambulance numbers such as 108 must be verified for the target state/region before inclusion.

## 8. Build and test order

1. Flutter patient shell, responsive layouts, OIDC login, roles, and consent.
2. NestJS API + PostgreSQL migrations + appointment booking + staff request queue.
3. Private health wallet, file scanning, patient-reviewed visit summary, and audit trail.
4. Local verified contact directory and explicit phone-dialer handoff.
5. Care-team messaging/video integrations and reliable staffed operational process.
6. Clinician-reviewed multilingual content, RAG, optional mood support, and locally governed trackers.
7. Hospital/lab integrations only with partners, consent, conformance, and operational support.

Use synthetic data until privacy/security review, clinical governance, and a controlled pilot are approved.
