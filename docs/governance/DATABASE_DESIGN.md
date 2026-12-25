# Database Design

**Bloom Care · MediQuest AI 2027 · v0.1 · 25 December 2026 · draft for approval**

Competition-scoped engineering reference derived from the existing v0.1 document pack. [Master plan](MASTER_PLAN.md) governs task status, approvals and decisions. This does not replace the historical broader product documents or establish a deployed API, database, clinical protocol, or completed implementation. If anything conflicts, stop and raise a change proposal with M1.

## 1. Logical relationships

> Proposed database for synthetic competition cases only. The system must not store real patient names, Aadhaar, phone numbers, RCH numbers or actual medical records.

~~~mermaid
erDiagram
    synthetic_case ||--o{ source_document : contains
    source_document ||--o{ source_span : defines
    synthetic_case ||--o{ extracted_fact : has
    source_span o|--o{ extracted_fact : supports
    extracted_fact ||--o{ verification_event : reviewed_by
    synthetic_case ||--o{ case_assignment : grants
    demo_actor ||--o{ case_assignment : assigned_to
    synthetic_case ||--o{ review_request : includes
    review_request ||--o{ review_event : has
~~~
Audit events reference approved synthetic objects. Full proposed fields are below.


*Simplified ERD: arrows indicate reference/association flow; one case may have multiple documents, facts, assignments and requests. Audit events reference approved synthetic objects. Knowledge sources and evaluation tables are omitted here for clarity.*

### Data model principles

Use generated opaque IDs, immutable source documents, separate fact drafts and review events. Facts may be missing or conflicting; no inferred default. Every record and decision must trace to the approved case and source version. Store timestamps in UTC; display local time when useful.

PostgreSQL is proposed in ADR-02. No database has been provisioned. M3 and M4 must confirm schema, migrations, authorization and retrieval requirements.

## 2. Core data dictionary

| Entity | Key fields / proposed type | Constraint / lifecycle |
| --- | --- | --- |
| demo_actor | id UUID PK; role enum; active bool | Synthetic identities only; no plaintext secret. |
| synthetic_case | id UUID PK; case_code text unique; family_id text; split enum | Approved provenance; train/dev/test separation. |
| case_assignment | case_id, actor_id FK; role; active bool | Composite uniqueness; authorized case access only. |
| source_document | id UUID; case_id FK; source_hash text; version int; body text | Immutable version; approved assets only. |
| source_span | id UUID; document_id FK; start/end int; exact_text text | Offsets in bounds; text agrees with document. |
| extracted_fact | id UUID; case_id FK; span_id nullable FK; field_code; value JSONB; unit text; state enum; version int | Missing null; span required for extracted claim; case/span consistency. |
| verification_event | id UUID; fact_id FK; actor_id FK; decision; reason; prior/current JSONB; created_at timestamptz | Append-only; compare version; approved correction path. |
| review_request | id UUID; case_id FK; actor_id FK; route; state enum; idempotency_key; rule_version | Unique actor/case/key; route reviewed; synthetic only. |
| review_event | id UUID; request_id FK; actor_id FK; state; created_at timestamptz | Allowed transitions; actor assignment required. |

*PK = primary key; FK = foreign key; UUID = universally unique identifier. Schema is a design, not deployed SQL.*

## 3. Knowledge, evaluation and security

| Entity | Fields / policy |
| --- | --- |
| knowledge_source | id; title; version; URL; license; permission; reviewer/date; approved flag. |
| knowledge_passage | source_id FK; locale; topic; stage; passage; hash; optional embedding; approved version. |
| environment_scenario | id; scenario_code; stage applicability; supplied source/time; status; reviewed reference. |
| evaluation_case / run | case/group ID; split; label reference; corpus/model/prompt/rule version; results and evidence path. Keep held-out inaccessible to tuning. |
| audit_event | actor_id; action; resource_type/id; timestamp; correlation_id; sanitized outcome; no raw prompt. |

### Indexes, transactions and deletion

Index case assignment(actor_id, case_id), facts(case_id, field_code), source spans(document_id), review requests(case_id, state) and audit resource/time. Use unique source version/idempotency constraints, foreign keys and check constraints for offsets/state. Verify case ownership with joins or row-level policy where adopted; frontend visibility is not enforcement.

Apply migrations to a clean local test DB; test rollback/reset with synthetic seed only. Keep data minimization, retention and restricted-asset removal documented. Do not store provider keys in tables or raw health content in logs. Consider encrypted storage and protected backups if an approved hosted demo is selected.

### Acceptance

Prove migrations, persistence, rollback, foreign key and case-consistency validation, unauthorized access denial, duplicate request handling and valid review-state updates. Record test outputs before accepting the schema.

*References: S1 D/E; S5 HLD/LLD; S6 ADR-02/07, BC-04, BC-07, BC-09/15.*

See the [SRS source register](SRS.md#source-register) for the engineering-pack source labels; the master plan has its own detailed source ledger.
