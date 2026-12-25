# Software requirements specification

**Bloom Care · MediQuest AI 2027 · v0.1 · 25 December 2026 · draft for approval**

Competition-scoped engineering reference derived from the existing v0.1 document pack. [Master plan](MASTER_PLAN.md) governs task status, approvals and decisions. This does not replace the historical broader product documents or establish a deployed API, database, clinical protocol, or completed implementation. If anything conflicts, stop and raise a change proposal with M1.

## 1. Purpose and scope

Bloom is a research prototype for antenatal record understanding, multilingual care information and human-controlled review. Its primary audience is a mother, frontline worker and clinical professional using approved synthetic cases. It will not diagnose, prescribe, predict an individual complication or contact an actual clinician.

The existing Flutter demo has responsive navigation, static facts and source lines, missing-field fixtures, a mock abstention response and locally simulated review. The next build replaces these with tested, persistent functions. The historical 18 passing tests were team-reported, not rerun in this planning review.

| User | Need | MVP outcome |
| --- | --- | --- |
| Mother | Understand reviewed information in a preferred language | Read verified facts; ask source-grounded questions. |
| Frontline worker | Review record gaps and provenance | Extract, inspect, verify or clarify. |
| Clinician | Review flagged concerns | Inspect assigned synthetic requests and acknowledge in prototype. |

### Stakeholder evidence

Five mothers reported concerns about pain, appetite, sleep, swelling, contractions and baby movement in Telugu conversations. On 7 Dec, the lead alone consulted a medical officer, ANM and nurse at PHC Kanumuru. Staff reported parallel paper and digital records, interruptions, repeated OTP entry, limited maternal access, digital-literacy concerns and risk of unsafe AI. These are qualitative, local accounts, not measured prevalence or clinical validation. The reported signed original must be retained securely.

*Sources: S1 sections B-D; S2 orientation; S3 MomSafe; S5 source inspection; S6 discovery register.*

## 2. Functional requirements

| ID / priority | The system shall | Acceptance evidence / backlog |
| --- | --- | --- |
| FR-01 P0 | Summarize approved synthetic records into structured, source-linked facts. Validate values, units and exact spans; allow worker corrections. | Different record input produces correct linked facts; invalid span rejected. BC-06. |
| FR-02 P0 | Flag absent fields and conflicting values explicitly; only explain documented follow-up. | Unknown stays unknown, conflicts remain visible, verified state persists. BC-07. |
| FR-03 P0 | Answer in user-selected English or Telugu using reviewed passages. Hindi remains proposed subject to review. Abstain when unsupported. | EN/TE input and requested output; valid citations; refusal for unsafe/unsupported requests. BC-10. |
| FR-04 P0 | Adapt approved guidance to documented pregnancy stage and supplied environmental scenario. | Stale or absent scenario handled; danger-sign routing overrides contextual guidance. BC-11. |
| FR-05 P0 | Route predefined clinician-reviewed danger signs independently before generative response. | Reviewed rule path, visible synthetic queue and offline fallback; no claim of actual delivery. BC-09. |
| FR-06 P0 | Authorize synthetic role and case assignment server-side. | Unauthenticated and cross-assignment attempts rejected. BC-04/08. |
| FR-07 P0 | Provide responsive screens, recoverable nonurgent drafts, honest pending/failed states. | Phone/tablet/web and provider/network failure tests. BC-05/12/16. |
| FR-08 P0 | Capture reproducible evaluation, baseline results, model/data declaration and limitations. | Frozen tests; separate missed facts, unsupported advice and danger-sign misses. BC-03/13/14/17. |

*All new-build requirements are proposed; none is marked implemented or accepted.*

## 3. Nonfunctional requirements and boundaries

| ID | Requirement | Verification |
| --- | --- | --- |
| NFR-01 | Use synthetic approved records, sources and services only. Keep secrets server-side and reject restricted data. | Permission register, secret/log scan, no real patient data. |
| NFR-02 | No diagnosis, prescribing, treatment advice or unreviewed thresholds; abstain when evidence is absent. | Clinician review; safety-negative cases; stop affected feature if critical failure. |
| NFR-03 | Server enforces role/assignment on every request; accurate review status. | Negative API tests, transaction and retry checks. |
| NFR-04 | Responsive and readable, local-language UI, accessible controls and explicit errors. | Widget and manual accessibility/device tests. |
| NFR-05 | Reproducible build, versioned contracts and model; measure actual latency and cost. | Clean setup, lockfiles, CI and actual logs. |
| NFR-06 | Versioned evidence, labels and approval records. No hidden-test tuning. | Test-pack manifest, provenance and reviewer decisions. |

### Scope exclusions

No actual patient records, identifiers, photographs, RCH/ABDM integration, telemedicine, emergency dispatch, photo-anemia estimation, diagnostic predictions or real deployment. Manual hydration, meal and activity logs or reminders are P1 only after P0 completion and approval. Postpartum/newborn capabilities are P2.

### Acceptance and change control

The Product Owner approves requirements and major changes. Peer review, genuine test logs, safety/privacy review and documented limitations precede acceptance. A blocked clinical feature is not complete and must not be presented as safe.

## 4. Milestones and open decisions

| Milestone | Required outcome |
| --- | --- |
| 13 Jan 2027 | Gate 2: working component, early baseline results, blockers (non-scored). |
| 25 Jan 2027 | Complete development, integration and testing; freeze verified candidate. |
| 31 Jan 2027 | Final package + five-minute demonstration by 23:59 IST. |

| Decision | Proposed, not approved |
| --- | --- |
| Stack | Flutter plus FastAPI/PostgreSQL; reconcile older NestJS/Next.js HLD/LLD. |
| Model / source | Authorized provider version, corpus rights, organizer approval and compute cap pending. |
| Language and reviewer | EN/TE minimum; Hindi target is conditional. Named clinician and bilingual reviewers pending. |
| Field evidence | Retain signed PHC original privately. Obtain prior permission for new visits. |

### Source register

*S1: Bloom Care Gate 1 proposal (9 Dec 2026), sections B-J.*

*S2: Calibo shortlisted-team orientation (24 Dec 2026), supplied slides and Otter transcript.*

*S3: MediQuest AI 2027 Challenge Guide, MomSafe and build standards.*

*S4: Competition Rules and Participation Guidelines, sections 8-14; Dataset References v1; Privacy Notice v1.*

*S5: Repository main 516ddfb54e05248aa0d995b28025a48d8f25b153; https://github.com/SaiSuryaHemanth2007/bloom-maternity-care.*

*S6: Bloom Care Project Master Plan, v0.1, 25 Dec 2026 (planning baseline).*

*This document is derived from the planning baseline and must be reviewed by the students before submission. AI assistance must be declared under the competition rules.*
