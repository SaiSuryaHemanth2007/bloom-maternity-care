# Low-Level Design

**Bloom Care · MediQuest AI 2027 · v0.1 · 25 December 2026 · draft for approval**

Competition-scoped engineering reference derived from the existing v0.1 document pack. [Master plan](MASTER_PLAN.md) governs task status, approvals and decisions. This does not replace the historical broader product documents or establish a deployed API, database, clinical protocol, or completed implementation. If anything conflicts, stop and raise a change proposal with M1.

## 1. Module responsibilities

| Module / contract | Design behavior |
| --- | --- |
| Identity / authorization | Read server-resolved role and case assignment; reject missing session, forbidden resource/action. Never trust role from client. |
| Records | Select approved synthetic document; maintain immutable source hash and version. Source spans use document ID, start/end offsets and exact text. |
| Extraction | Validate JSON shape, normalized field/value/unit and span. Unknown has null value, no estimate. Draft only until human review. |
| Verification | Record fact ID, decision, actor, reason, old/new value, time and source span; publish only reviewed facts. |
| Safety | Use versioned clinician-approved rules before generation; if review/config unavailable, do not provide unreviewed health reply. |
| Companion | Retrieve licensed/reviewed passages by locale and stage; validate citation IDs and support, otherwise abstain. |
| Review | Persist request and event transactionally. Idempotency key is scoped to actor/case and operation; never imply external transmission. |
| Context | Use explicit stage/scenario metadata; unknown or stale context does not override safety. |

### Suggested code organization

Retain apps/patient_app; isolate domain models, API adapters, role screens, localization and widget tests. Proposed apps/api contains versioned routers, schemas, application services, repositories, AI provider interface, policy/config and pytest suites. Add migrations, evaluation harness and docs after ADR approval.

*Keys and endpoints below are design contracts, not functioning routes.*

## 2. API contract and validation

See [API_CONTRACT.md](API_CONTRACT.md) for the proposed endpoint table, validation, status/error envelope and contract approval. Maintain that document as the one scoped API reference.

## 3. Safe runtime sequence

~~~mermaid
flowchart TD
    A[Validate role, case and input] --> B{Independent reviewed safety gate}
    B -->|Routine with approved configuration| C[Retrieve approved passages]
    B -->|Reviewed escalation| D[Synthetic review and approved guidance]
    B -->|Unavailable or uncertain| E[Abstain / disable affected feature]
    C --> F[Constrained generation and validation]
    F -->|Supported| G[Return cited response]
    F -->|Unsupported| E
~~~


If reviewed safety rules flag a concern, do not enter routine generation. Display approved escalation instructions and a synthetic review path. If rule config or evidence is unavailable, abstain. A network failure must not suppress approved offline essentials.

| Object | Allowed states / invariant |
| --- | --- |
| Fact | draft -> verified or needs_clarification. Conflicts remain separate; source unmodified. |
| Review request | Local draft -> persisted pending -> acknowledged -> reviewed. Failed network/unsent is not received. Explicitly label simulated real-world contact. |
| Assistant | information, abstain, clinician_review or urgent_guidance only under approved policy; citations must resolve. |

### Testing contract

Contract tests verify invalid payloads, authorization, duplicate submissions and concurrent edits. Model tests verify schema/citation rejection, prompt injection and timeout. Integration checks verify reload persistence and exact state transitions.

*References: S1 D/E/F; S3; S4 §§9,12; S5 LLD and Dart demo sources; S6 FR/BC/ADR register.*

See the [SRS source register](SRS.md#source-register) for the engineering-pack source labels; the master plan has its own detailed source ledger.
