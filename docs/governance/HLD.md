# High-Level Design

**Bloom Care · MediQuest AI 2027 · v0.1 · 25 December 2026 · draft for approval**

Competition-scoped engineering reference derived from the existing v0.1 document pack. [Master plan](MASTER_PLAN.md) governs task status, approvals and decisions. This does not replace the historical broader product documents or establish a deployed API, database, clinical protocol, or completed implementation. If anything conflicts, stop and raise a change proposal with M1.

## 1. Architecture overview

> Proposed architecture: preserve existing Flutter screens and build one modular backend. FastAPI + PostgreSQL is a candidate, not a final selection.

~~~mermaid
flowchart TD
    A[Existing adaptive Flutter client] --> B[Authorized modular API]
    B --> C[Record service]
    B --> D[Independent reviewed safety router]
    B --> E[Review service]
    C --> F[(Synthetic case and source data)]
    D -->|Routine only| G[Approved retrieval and AI adapter]
    D -->|Flag or uncertainty| E
    E --> H[(Synthetic review and audit events)]
~~~


The app may offer role-sensitive views within the existing Flutter codebase, but role selection never confers permission. Identity, case scope and action authorization are enforced by the backend. The AI provider remains server-side; the frontend never holds provider credentials.

*Logical architecture, not a diagram of deployed services. Source: S1 section D, S5 existing HLD/LLD, S6 ADRs.*

## 2. Components and interfaces

| Component | Responsibility | Owner |
| --- | --- | --- |
| Flutter client | Responsive welcome, mother/worker/clinician views, citations and honest status. | M2 |
| Identity and case access | Synthetic identities, session and case assignment validation. | M3 |
| EvidenceTrace | Extraction adapter; schema, field/unit and span validation. | M4 |
| MissingInfo | Required-field and conflict checks; immutable source; correction events. | M3/M4 |
| SafetyGuard | Approved deterministic checks before model; fallback independent of provider; review queue. | M1/M3/M4 |
| Bloom Intelligence | Reviewed multilingual content, retrieval, constrained response and abstention. | M4 |
| ClimateAware | Stage and supplied scenario metadata; reviewed contextual material. | M4 |
| Review and persistence | Authorized request state, idempotency, audit and read-only mother summary. | M3 |
| Evaluation | Baseline runner, held-out cases, per-language results and run provenance. | M4/M3 |

### System boundaries

No real-patient data, live hospital integration, live RCH/ABDM, emergency dispatch, medical diagnosis or prescribing. External AI access is conditional on organizer approval, license, quota and cost. Use supplied weather scenarios, not personal geolocation.

Untrusted record text, retrieved content and model outputs are data, not system instructions. Validate them before use. Separate clinical review from routine code review.

## 3. Architecture decisions and deployment

| ADR | Recommendation / reason | Status |
| --- | --- | --- |
| ADR-01 | Reuse Flutter adaptive client; avoid building a second frontend unnecessarily. | Pending PO |
| ADR-02 | FastAPI modular monolith + PostgreSQL; optional pgvector only if retrieval spike needs it. Old repo lists NestJS/Next.js. | Pending PO |
| ADR-03 | Provider adapter; choose exact authorized model after quality/terms/quota check. | Blocked |
| ADR-04 | English and Telugu first; Hindi subject to bilingual review. | Pending PO |
| ADR-05 | Supplied weather/context fixtures; no real-time location dependency. | Pending PO |
| ADR-06 | Local reproducible demo first; hosted environment only after approval. | Pending PO |
| ADR-07 | Versioned approved synthetic data/content and source register. | Permissions pending |

### Release architecture

Separate local development, test and competition demo environments. Pin package and model versions; seed only approved synthetic fixtures. Keep secrets in environment configuration; maintain a sanitized example file. Define backup/restore and incident procedures before deployment. Provide documented clean setup and judges run/view access.

*References: S1-D/F/H; S2 final package; S3; S4 rules §9 and §12; S5 pinned repository; S6 ADR register.*

See the [SRS source register](SRS.md#source-register) for the engineering-pack source labels; the master plan has its own detailed source ledger.
