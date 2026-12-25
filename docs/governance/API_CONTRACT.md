# Proposed API contract

**Bloom Care · MediQuest AI 2027 · v0.1 · 25 December 2026 · draft for approval**

Competition-scoped engineering reference derived from the existing v0.1 document pack. [Master plan](MASTER_PLAN.md) governs task status, approvals and decisions. This does not replace the historical broader product documents or establish a deployed API, database, clinical protocol, or completed implementation. If anything conflicts, stop and raise a change proposal with M1.

## 2. API contract and validation

| Method and route | Purpose / policy |
| --- | --- |
| GET /v1/me | Resolve current synthetic actor and scopes. |
| GET /v1/cases/{case_id}/source | Assigned worker/clinician accesses immutable approved synthetic source. |
| POST /v1/cases/{case_id}/extract | Create draft extraction; worker only; validate every fact span. |
| POST /v1/facts/{fact_id}/verify | Worker verifies or flags; reason, version and provenance bound to fact. |
| GET /v1/cases/{case_id}/summary | Assigned mother/worker/clinician; mother sees verified/unknown state only. |
| POST /v1/cases/{case_id}/questions | Assigned actor; input/output locale, question, scenario; safety before model. |
| POST /v1/cases/{case_id}/review-requests | Create synthetic request from approved route; idempotency required. |
| GET /v1/review-requests; POST /v1/review-requests/{id}/events | Assigned clinician queue and approved state transition. |

### Response envelope

Use JSON with request_id, status, data and safe error code. For assistant: route, answer, citation_ids, rule_version, model_version (if called) and uncertainty. For facts: field_code, value, unit, source_span_id, state and version. Missing, conflict and unsupported are distinct states.

Return 400/422 for invalid input, 401 unauthenticated, 403 forbidden, 409 version conflict/invalid transition, and 503 unavailable provider; no secret or raw error in UI. Attach correlation IDs without clinical text.

*Proposed contract. Freeze OpenAPI and policy table before integration.*

Before coding, M3 drafts an explicit versioned OpenAPI schema (types, request/response shape, errors, role/action matrix and examples) and obtains M1/M2/M4 review. This is the candidate contract from the v0.1 plan; do not treat it as a live or frozen schema.
