# Bloom Maternity Care
## Project Master Plan & Delivery Register

**Team:** Bloom Care · Dhanekula Institute of Engineering and Technology (DIET)  
**Competition:** MediQuest AI 2027 · MomSafe  
**Baseline date:** 25 December 2026 (IST)  
**Document version:** 0.2 · Product Owner decisions recorded 26 December 2026 — S0 acceptance pending  
**Owner:** Sai Surya Hemanth Sanapathi (Team Lead / Product Owner)  
**Repository:** https://github.com/SaiSuryaHemanth2007/bloom-maternity-care  
**Historical prototype baseline verified at planning review:** main / 516ddfb54e05248aa0d995b28025a48d8f25b153 (6 December 2026)

This editable register is the Product Owner-approved single source of truth (A-07, 26 December 2026). Update the relevant row, evidence link, owner and date at each review rather than creating competing versions. This public-safe update records the Product Owner decisions; peer review and merge remain required. The private source is retained separately. Use the approved repository register after acceptance. Do not put signed letters, interview identifiers beyond approved attribution, private contact details, restricted datasets or credentials in the public repository.

---

## 1. Executive decision brief

Gate 1 shortlisting is reported by the team lead. The 24 December orientation calls for one complete, safely evaluated journey, not a production hospital platform. Build on the existing Flutter prototype; replace static and local simulations with tested, source-grounded processing and a synthetic, persistent clinical-review workflow. The real product opportunity is record understanding and care coordination, not a general pregnancy chatbot or clinical diagnosis.

**Milestone priorities:** prove one working AI component at Gate 2; integrate and test the four mandatory MomSafe capabilities by 25 January; package the verified demonstration by 31 January. All release decisions remain with the Product Owner, subject to competition and clinical constraints.

### Official calendar (latest orientation)

| Date (IST) | Organizer milestone | Bloom deliverable |
|---|---|---|
| 24 Dec 2026 | Build begins; confirm scope, responsibilities, data permissions | Formal build baseline and permissions register |
| 13 Jan 2027 | Gate 2 non-scored review | Working component, early baseline results, limitations and blockers |
| 25 Jan 2027 | Development, integration and testing complete | Frozen tested competition release candidate and evidence |
| 31 Jan 2027, 11:59 pm | Final submission deadline; no extension per orientation | Working prototype, five-minute demo, technical and evidence package |
| Feb 2027 | Gate 3 / finals (older rules list 8 Feb results and 20 Feb presentation) | Only if selected; confirm updated dates with organizer |

The 24 December orientation supersedes the earlier 14 Dec start / 28 Dec review dates and calls for a five-minute user journey instead of the older rules' ten-minute demonstration. Confirm exact submission specifications with the follow-up organizer email. Rules §9 explicitly permits an environment outside the Calibo Sandbox; the older challenge guide describes Sandbox use. Confirm external model authorization, compute caps and run/view access. Support sessions are planned on Fridays; verify actual invitation and timing.

### Gate 3 rubric and evidence

| Criterion | Weight | Evidence to produce | Accountable |
|---|---:|---|---|
| Technical implementation and validation | 30% | Reproducible integrated prototype, code, HLD/LLD, automated tests, unseen-case results | M1, M3 |
| Field evidence and problem insight | 20% | PHC consultation and five-mother themes, traceability to design, approved synthetic task feedback | M1, M2 |
| Measured impact vs baseline | 20% | Frozen test results, baseline comparisons, honest failures and paired review task | M4, M3 |
| Clinical relevance and responsible AI | 20% | Source permissions, reviewed rules, bilingual review, incident tests, limitations | M1, M4 |
| Presentation for nontechnical audience | 10% | Five-minute mother-centered journey, clear visuals, contribution statements | M1, all |

No score is assigned until evidence exists. No feature completeness percentages are inferred from screenshots.

## 2. Discovery evidence and current workflow

### Source ledger

| ID | Source inspected | Use and qualification |
|---|---|---|
| S1 | Gate 1 proposal, 09 Dec 2026, 12 pages, titled Bloom Care – DIET – MediQuest AI 2027 Proposal – 09-12-2026(2).pdf | Sections B–J: actual stated scope, team ownership, targets, constraints and earlier-work disclosure |
| S2 | 24 Dec orientation screenshots (challenge checklist, safety, milestones, final evaluation, next steps, references), and supplied Otter transcript/summary | Newer dates, deliverables, explicit language interaction requirement, permissions, support; transcript is automated, slides preferred for exact milestones |
| S3 | MediQuest AI 2027 Challenge Guide, MomSafe pp. 2 and 5 | Four mandatory capabilities, evaluation and safety constraints |
| S4 | Competition Rules and Participation Guidelines §§8–14 | Optional Sandbox, authorized tools, integrity, data restrictions, Gate 2 non-scored, final rubric |
| S5 | Dataset References v1, pp. 2–3 | Candidate sources and license/approval duties; not automatic approval |
| S6 | Competition Privacy Notice v1 | Participation privacy, no patient research authorization |
| S7 | Repository main commit 516ddfb; README, app/API/portal READMEs, HLD/LLD, scope, safety docs, Dart source and test files | Static source inspection; runtime tests not rerun |
| S8 | PHC_Visit_Confirmation.pdf (saved copy) | Blank signature and date fields; team reports separate signed original; obtain secure copy/confirmation for evidence |
| S9 | S1 §C, §H, §J and user's prior stakeholder detail | Self-reported field evidence and pre-build history, not an independent clinical validation |

### PHC Kanumuru: as-is and design response

On 7 December, M1 alone visited and consulted a medical officer, an ANM and a supporting nurse. The reported flow was initial visit → RCH registration → later visit/report updates in paper and digital records → examination → clinician-directed care. Specific local observations and associated backlog IDs:

| Reported finding | Design response | Traceability |
|---|---|---|
| Paper and digital records maintained; repeated transcription/record review is a plausible burden | Source-linked facts, explicit missing and conflicting fields, worker verification | BC-06, BC-07 |
| Access to RCH at facility reported as limited to ANM and doctor; no direct mother access | Authorized, synthetic maternal view of reviewed summary; not live RCH integration | BC-04, BC-08 |
| Server interruptions and OTP re-entry; periodic renewal described by staff | Recoverable drafts, status/error feedback, retry; do not bypass authentication | BC-05, BC-12 |
| Concern about rural digital literacy | Simple regional-language UI, large touch targets and assisted usability tasks | BC-10, BC-16 |
| Concern about potentially harmful AI advice | Independent reviewed danger-sign routing, abstain when unsupported, clinician review | BC-09, BC-11 |
| Doctor discussed prior eSanjeevani training and asked for differentiation | Show pre-consultation evidence review and multilingual explanations; not teleconsultation replacement | BC-06, BC-10, BC-14 |

The five informal mother conversations were in Telugu, face-to-face/phone, home-based; reported discomfort, appetite, sleep, swelling, contractions, water breaking and baby movements. Convert themes into reviewed educational question scenarios, not patient records or diagnoses. No patient identifiers or photos were reportedly collected. No observed local baseline time, frequency or prevalence; no fabricated visit frequency, time saving or clinical endorsement. The prototype was described verbally at PHC, not demonstrated. Doctor offered informal support, not formal clinical reviewer acceptance. The signed confirmation is reported in S1; the inspected copy (S8) was unsigned, so verify the signed original privately and retain only necessary evidence. Future visits require appropriate prior written permission; don't treat the prior reported exception as blanket permission.

### DBIM framing

- Business owner: lead/product owner; frontline worker, mother and clinical professional are target users, not confirmed customers.
- Current-state bottleneck: repeated checking and access to understandable information; extent to measure.
- Target decision: worker identifies verified facts and gaps, mother understands approved follow-up, clinician decides next action.
- Rationalization: mandatory MomSafe and safety first; optional wellness only after core exit criteria. Value = reduced review effort and maintained accuracy, not mortality or clinical risk reduction.
- Future institutional adoption is a hypothesis; no PHC integration, procurement or partnership confirmed.

## 3. Current-state engineering audit and gap analysis

| Capability | Status at baseline | Evidence / gap | Next acceptance proof |
|---|---|---|---|
| Flutter responsive onboarding; role views; Bloom visual system | Existing prototype code | Welcome screen and app root; source tests for phone/tablet/desktop | Rerun analyze/test; capture current screens |
| EvidenceTrace | Fixture only | demo_workflow.dart has hard-coded BLOOM-SYN-001 facts/line references | Variable approved synthetic input; extracted facts validated against actual source spans |
| MissingInfo | Fixture only | Missing blood group/follow-up displayed; local verify/flag | Deterministic schema/checklist; unknown/conflict correctly distinguished, persistent review |
| Bloom Intelligence | Mock abstention only | MockBloomAiProvider always abstains; no evidence collection/provider | Authorized model + reviewed retrieval; citations and safe abstention; compare FAQ |
| Multilingual | Partial UI | DemoStrings EN/TE/HI navigation; record content English | EN↔TE question and answer in either language; bilingual content evaluation; Hindi pending scope decision |
| ClimateAware | Planned | Supplied stage/weather scenarios not demonstrated by current record slice | Approved contextual behavior and missing/expired scenario handling; safety precedence |
| SafetyGuard | Simulated handoff | Demo does not assess symptoms; local review button only | Clinician-approved rules/expected actions, deterministic route independent of model; simulated real-world delivery labeled |
| Staff/role authorization | Demo only | Role selector is not sign-in; UI role changes are not permissions | Synthetic accounts/session, server-side ownership and assignment denial tests |
| API / database | Starter docs, not connected | README says NestJS/Next.js planned; proposal FastAPI/Postgres/pgvector | Approved ADR, health endpoint, schema migrations, persisted transitions and tests |
| Connectivity & error recovery | Planned | No live backend in demo | Provider/network failure, recoverable nonurgent draft, queued vs received vs reviewed distinction |
| Evaluation | Planned | Widget test code exists; Gate 1 reports 18 tests and clean analysis | Rerun baseline; freeze grouped synthetic test pack, run comparisons, publish actual outcomes |
| Safety, security, deployment | Planning only | Proposed HLD/LLD; public repo; no push CI run returned for inspected SHA | Reviewers/permissions, secrets and access-control audit, CI/build receipts and controlled demo |
| Wellness | Placeholder/optional | Demo text says future, no personal logs stored | Defer until core gates pass and reviewed content is available |

Static evidence: app.dart routes to BloomWelcomeScreen; demo_workflow.dart defines fixed facts, missing markers and mock response; bloom_demo_screen.dart uses local state to change review status; test sources cover provenance display, missing fields, abstention, simulated review, responsive layouts and language navigation. Branch search returned main and four existing feature branches (flutter-foundation, momsafe-mvp, sleelavinay-member2-ui, welcome-demo-entry). GitHub repository is public; main SHA confirmed via commit history. No Flutter or Dart executable in this workspace, so runtime tests/emulator, full dependency/security scan and complete repository tree are not verified today. No repository file changed.

## 4. Competition MVP requirements (draft PRD)

**Personas:** mother using simple local-language guidance; frontline worker checking synthetic records; clinician reviewing flagged concerns in a synthetic test workflow.  
**Single journey:** open approved synthetic antenatal case → extract structured facts with source evidence → flag missing/conflicting items → worker verifies/corrects → mother views reviewed summary and asks in preferred language with supplied stage/weather context → independent safety gate routes predefined concerns to clinician workspace → clinician records simulated next step → mother sees actual prototype receipt/review status only after persistence/acknowledgment.

| ID | Required outcome | Functional requirements and trace |
|---|---|---|
| FR-01 | Source-linked record summary | Accept approved synthetic record formats only; validated fields, source ID and span; human correction; BC-06 |
| FR-02 | Missing/conflicting info and follow-up | Missing values explicitly unknown; conflicts not silently merged; documented follow-up only; BC-07 |
| FR-03 | Multilingual companion | Approved source retrieval; two-way language input/output, minimum English and Telugu based on orientation; user-selected output; citations; insufficient-evidence abstention; BC-10 |
| FR-04 | Stage and context adaptation | Use recorded stage + explicitly supplied scenario/time/source; no inferred individual risk or dismissal of warning signs; BC-11 |
| FR-05 | Danger-sign escalation | Reviewed deterministic routing before generation; urgent pathway independent of AI/network; persisted synthetic review state and no claim of external delivery; BC-09 |
| FR-06 | Role-reviewed access | Synthetic distinct sessions and backend authorization; only assigned case access, least privilege, disclosure of demo mode; BC-04, BC-08 |
| FR-07 | Resilience and accessibility | Error states, draft recovery and language labels, responsive layout, legibility, keyboard/touch navigation; BC-05, BC-12, BC-16 |
| FR-08 | Evidence of performance | Unseen held-out evaluation, reproducibility, failure disclosure, contribution and model/data statements; BC-03, BC-13, BC-14, BC-17 |

### Nonfunctional / safety acceptance

NFR-01: no real or identifiable patient data, no images of patients, no unlicensed content/hidden test access, no real RCH or live clinician integration. Server-side secrets with log redaction and explicit data retention for synthetic development; no direct provider credentials in app.  
NFR-02: verified source references, abstention on unknown or unsupported claims, never diagnose, prescribe or adjust medications. Rule approval and translation review required; no all-clear from missing data. A critical safety error blocks affected functionality.  
NFR-03: server returns correct result/error for unauthorized requests, bad schema and unavailable model. Test negative access and provider failure. Synthetic request receipt and review distinguish app persistence from any actual clinician contact.  
NFR-04: phone/tablet/web UI test, accessible controls and language switching. Local approved essential guidance shown independently of AI/network; no emergency queue-as-success.  
NFR-05: versioned, reproducible build and model, stable API contract, documented dependencies, measured latency/cost rather than unverified guarantees.  
NFR-06: evidence artifacts retain provenance, case IDs, version/hash, model version, reviewer role/date, command/logs and limits.

**Out of competition scope:** diagnosis/risk scoring, dosing, medication changes, patient photographs, photo-anemia estimation, live patient recruitment/data, live RCH/ABDM or eSanjeevani connection, emergency dispatch, real telemedicine, hospital bookings/payments, production deployment, postnatal/newborn modules. P1 optional: manual wellness logs (water, meals, activity), reviewed educational links, appointment reminders only if safe and remaining capacity; no specific nutrition/activity targets without review. Hindi is a Gate 1 planned language, retain as a target if qualified bilingual review can be secured; do not silently promise or deploy unreviewed Hindi.

## 5. Organization and responsibility matrix

Existing Gate 1 allocation retained, subject to each member's confirmation. Organizational titles are functions, not credentials; AI assistance is advisory only, not a team member or clinical authority.

| Person | Primary operating responsibilities | Planned h/week |
|---|---|---:|
| M1 Sai Surya Hemanth Sanapathi | Team Lead / Product Owner; architecture, project governance, stakeholder and safety coordination, final approvals | 20 |
| M2 Vinay | Flutter, UI/UX, accessibility and localization UI; user feedback and frontend QA | 18 |
| M3 Bhavya Sri | Backend, persistence, integration QA, DevOps and security implementation | 18 |
| M4 Rupa Sri | AI/ML, data, evaluation, retrieval and evidence documentation | 18 |
| Total | Previous commitment; reconfirm after shortlisting | 74 |

| Professional function | Responsible | Review/approval |
|---|---|---|
| Chief Technology Officer | M1 | M3, M4 advise; M1 approves ADRs |
| Project Manager | M1 | All report; M1 approves scope/timing |
| Product Manager | M1 | M2, PHC feedback (with permission) |
| Business Analyst | M1 + M2 | M1 verifies requirements |
| Healthcare Domain Researcher | M1 + M4 | Qualified clinician reviews health content; unconfirmed |
| Solution Architect | M1 + M3 | M4 review AI boundaries; M1 approves |
| UI/UX Designer | M2 | M1 acceptance, M3 accessibility check |
| AI/ML Engineer | M4 | M3 tests, clinician/bilingual reviewer for safety |
| Flutter Developer | M2 | M1/M3 peer PR review |
| Backend Engineer | M3 | M1/M4 peer PR review |
| Data Engineer | M4 | M3 schema review, M1 data approvals |
| Quality Assurance Engineer | M3 coordinates; all test own modules | Cross-review: M4 tests API, M3 tests AI, M1 tests UI; M1 release signoff |
| Security and Privacy Engineer | M3 | M1 oversight; independent peer review |
| DevOps Engineer | M3 | M1 approves deployment/major merges |
| Technical Documentation Specialist | M1 coordinates; all own module docs | M2 packages demo; M1 reviews |

No assignment of clinician authority to students. Clinical and bilingual reviewer appointment, written scope and review records pending. Any change to registered team membership requires organizer approval.

## 6. Architecture decision register (proposed, not approved)

| ADR | Decision under consideration | Rationale / validation | Status |
|---|---|---|---|
| ADR-01 | Preserve Flutter and existing Bloom Clinical design; use existing adaptive screens for all three synthetic roles | Avoid a second frontend unless essential; test role boundaries server-side | Awaiting M1 |
| ADR-02 | FastAPI modular monolith + PostgreSQL, narrowly scoped retrieval index (pgvector only if needed) | Align Gate 1 and Python AI; existing HLD/LLD instead list NestJS/Next.js starter; reconcile after stack spike | Stack approved in A-03; detailed ADR and runtime verification pending M1/M3 |
| ADR-03 | Model provider behind server adapter; exact model TBD; provisional Gate 1 named Gemini 3.5 Flash-Lite | Confirm current availability/terms, quota, cost, organizer authorization, test quality on approved synthetic dev set; no arbitrary model lock-in | Blocked on provider approval |
| ADR-04 | English and Telugu minimum; Hindi stretch subject to validated translations | Orientation explicitly calls for English/local-language bidirectional Q&A; prior proposal EN/TE/HI | Approved A-04; reviewer availability pending |
| ADR-05 | Supplied stage/weather fixtures, not real geolocation/weather service | Core challenge explicitly accepts supplied context; avoid extra provider, privacy, reliability burden | Awaiting M1 |
| ADR-06 | Local reproducible demo first; no public release or remote service until approval | Judges need run/view access; use secure authorized environment and synthetic data | Awaiting M1 |
| ADR-07 | Versioned synthetic dataset and permissions register; approved content versioned separately; no real data | Competition-specific restrictions narrower than general future de-identification possibilities | Approval pending |

Proposed HLD: Flutter client (mother / worker / clinician) → authenticated API → record extraction + schema/provenance validator, missing/conflict checks, review service, safety router, source retrieval/AI adapter, context module → PostgreSQL (synthetic cases, source lines, facts, review states, approval metadata, audit events). Safety router precedes routine answer generation and remains independent of model; emergency guidance reviewed and available without model/network. Clinical content and data license register gate ingestion. Candidate schema: synthetic_case, source_document, source_span, extracted_fact, verification_event, user_role_assignment, knowledge_source, passage, scenario, review_request, review_event, evaluation_case, audit_event. Detailed keys/API contracts/threat model belong to S1; no raw real patient data or credentials.

No implementation stack choice is final until M1 approval. Exact model, translation provider and production rate estimates must be verified against approved provider documentation when selecting; no medical thresholds defined here.

## 7. Prioritized product backlog (single source of task status)

P0 = mandatory or required safety/evaluation/competition dependency; P1 = desirable only after core stable; P2 = deferred. Initial status is Ready for planning, Blocked, Planned, or Deferred; none of the new-build stories is marked Complete. Estimates below are provisional team effort, not elapsed time. All stories require linked PR/test evidence, documentation and acceptance by designated reviewer; see definition of done.

| ID / priority / sprint | Owner / reviewer | Story and implementation steps | Dependencies / risk | Acceptance evidence | Initial status |
|---|---|---|---|---|---|
| BC-01 P0 / S0 | M1 / all | Baseline scope: read rules; retain SHA; verify permission and clarify follow-up; confirm roles and ADR decisions; capture approvals | Prior-work acceptance and follow-up rules not verified | Approved PRD/roadmap, scope log, source receipts, named owners | In progress — PO decisions merged; Python exclusions merged; dependency candidate in review; runtime, permissions and S0 acceptance pending |
| BC-02 P0 / S0 | M4 / M1 | Register each source and asset; record edition, provenance, full license, terms, organizer approval, redistribution, content reviewer; quarantine anything pending | Source rights, external AI caps, clinician review | Every ingested asset has affirmative permission and review record; unapproved stays out | Blocked |
| BC-03 P0 / S0–S1 | M4 / M3 | Design schema/labels; author or generate approved synthetic cases; group duplicates/translations; independently label and adjudicate; freeze holdout hash; build regex/checklist/FAQ/keyword baselines | Approved synthetic data; clinician review for clinical labels | Versioned dev/test manifest, baseline runner, documented denominators, no tuning on hidden set | Blocked on permissions |
| BC-04 P0 / S1 | M3 / M1 | Define OpenAPI contracts; create minimal API and migrations; assign synthetic users/roles; enforce server-side access; seed approved fixture | ADR-02, BC-03, no real account data | API tests incl. 401/403 and cross-user denial; restart persistence; docs | Planned |
| BC-05 P0 / S1 | M2 / M3 | Reproduce Flutter build; retain welcome/theme; replace mock data access via interface; test phone/tablet/web and connection failure | SDK compatibility, BC-04 contract | Analyze/test logs, original baseline screenshot, API-driven success/error view | Planned |
| BC-06 P0 / S1 | M4 / M3 | As worker, extract variable approved synthetic facts; strict JSON, value/unit/span validation; compare model adapter with regex; expose source evidence | BC-02/03/04; authorized model; malformed output | ≥90% extraction F1 target on held-out set; missed facts count; actual spans resolve; unknowns not invented | Planned |
| BC-07 P0 / S1 | M3 / M4 | As worker, see required-field gaps/conflicts; apply checklist, verify/correct with reason; persist immutable source and review event | Field schema, BC-04/06 | ≥95% missing-field recall target; tests for contradictory and absent values; reload retains review | Planned |
| BC-08 P0 / S2 | M2 / M3 | As mother, view only assigned reviewed summary; show pending/verified/unknown; add citation view and simple labels | BC-04/07; no live RCH | Server denies unassigned record; mother sees reviewed values after persistence; no fake access | Planned |
| BC-09 P0 / S2 | M1 + M3 / M4 + clinician | As care team, see flagged concern; clinician-approved rules and safe fallback; route before model; persist synthetic review; separate saved/received/reviewed and no external dispatch | Qualified clinical reviewer essential; rules not invented | 100% predefined danger-sign recall target, misses & false alerts; test bypass and network failure; no output suggesting external contact | Blocked on review |
| BC-10 P0 / S2 | M4 + M2 / M3 + bilingual/clinical reviewers | As mother, ask in English/Telugu and choose reply language; retrieve approved passages, reject unsupported citations, refuse unsafe requests; localize content | BC-02/03/09; authorized provider and reviewers | Evaluation per language and EN↔TE, source support and answer correctness; ≥95% preservation, zero critical translation errors target | Blocked on content/review |
| BC-11 P0 / S2–S3 | M4 / M1 + clinician | As mother, see documented stage/supplied environmental scenario with provenance; context-specific approved guidance; safety route always takes priority | BC-09/10; approved scenario data | Scenario tests including missing/stale context and danger-sign overlap; no clinical risk prediction | Planned |
| BC-12 P0 / S2–S4 | M3 + M2 / M1 | Handle provider timeout, backend offline, draft/retry for nonurgent requests, no duplicate submissions, labels for queue/receipt; cached approved essentials | BC-04/09, reviewed content | Tests for retry, duplicate, restart, failed handoff, unsupported context; no false success | Planned |
| BC-13 P0 / S3 | M1 + all / M3 | Gate 2: run working extraction end-to-end; report early baseline metrics with counts and failures; demonstrate unfinished components honestly; capture blockers | BC-03/05/06/07; dependencies may remain unresolved | Rehearsal and early results, updated issue register, mentor questions; actual component not hardcoded | Planned |
| BC-14 P0 / S4 | M4 / M3 + clinician/bilingual reviewers | Freeze versions; compare held-out extraction, missing, FAQ, safety, language, context; report counts, uncertainty and costs; separate dev fixes from locked evaluation | BC-03/06–12; qualified review, approved datasets | Reproducible results sheet, denominators, failures, missed facts/unsupported advice/missed danger signs separately; no hidden tuning | Planned |
| BC-15 P0 / S4–S5 | M3 / M1 + M4 | Threat model; secret/dependency scan; role/assignment/authorization tests; prompt injection, untrusted source and log checks; incident response | BC-04/09/10; public repository | No unresolved critical findings; stop/report if unsafe output/exposure; CI/build receipts | Planned |
| BC-16 P0 / S4 | M1 + M2 / M3 | Request permission for PHC synthetic usability exercise; compare paired manual vs assisted review; capture aggregated observations and limitations; clinical/bilingual reviews | Permission, assigned participants, no patient data; if absent report gap | Paired task results, accuracy and median time; reviewer/permission evidence; no unsupported local impact claim | Blocked on permission |
| BC-17 P0 / S5–S6 | M1 + all / all | Freeze release candidate; rerun integration/security/safety checks; write HLD/LLD/setup/cost/AI data and contribution statements; rehearse five-minute journey; package and obtain approval | All core stories plus no unresolved safety/data issue | Verified run/view instructions, evidence, exclusions, demo artifact, final receipt | Planned |
| BC-18 P1 / after S5 only | M2 / M1 + clinician | Optional manual wellness logs (water, meal, activity)/reminders only if capacity and content approval; avoid recommendations/targets | P0 acceptance and review; deadline | Synthetic only, no medical claims, automated tests, approved change | Deferred |
| BC-19 P2 / post-competition | M1 / all | Later postpartum/newborn support, booking/telemedicine and production integrations | Separate permissions, governance, product research | New roadmap and authorization, not competition promise | Deferred |

Implementation standards: for each story create issue with this ID, acceptance criteria, dependencies, subtasks and chosen evidence path; create feature branch (e.g. feature/BC-06-evidence-trace), small commits, open PR, peer review, run tests, record results, then seek M1 approval for major merges. No direct push to main or deployment without approval. Set up branch protection/CI only after M1 agrees; do not assume installed.

## 8. Sprint and milestone plan

**Capacity estimate:** 74 hours/week previously planned, reconfirm availability and holidays. From 25 Dec through 25 Jan inclusive = 32 days, prorated ~338 team-hours; through 31 Jan = 38 days, ~402 hours. The table rounds gross capacity and reserves about 20% for blockers, review, learning and coordination; commitments are provisional. No seven-week assumption. Unused capacity goes to mandatory gaps, not automatic feature expansion.

| Sprint | Dates | Approx. gross / proposed task h | Scope and deliverables | Exit checkpoint |
|---|---|---:|---|---|
| S0 Initiation / scope freeze | 25–27 Dec | 32 / 24 | M1 BC-01 (8h), M4 BC-02/03 (6h), M3 stack/CI baseline spike (5h), M2 Flutter setup/reproduction (5h) | PO approves story scope, owners, permissions path, repo baseline and initial decisions |
| S1 Foundation + extraction | 28 Dec–3 Jan | 74 / 58 | M1 ADR/PRD (15h), M2 BC-05 (14h), M3 BC-04/07 (14h), M4 BC-03/06 (15h) | Variable synthetic extraction + evidence spans and missing-field review; baseline runner; backend contract |
| S2 Integrated journey | 4–10 Jan | 74 / 58 | M1 clinical coordination BC-09 (14h), M2 BC-08/10 (15h), M3 BC-09/12 (14h), M4 BC-10/11 (15h) | Working component stable; multilingual/context/safety integration subject to approvals; label unfinished |
| S3 Gate 2 | 11–13 Jan | 32 / 24 | M1/M2 demo & blocker pack (6h each), M3 integration evidence (6h), M4 early results (6h), complete necessary BC-11 demo if permitted | Non-scored review: present functioning component, honest early results, specific blockers |
| S4 Validation & stakeholder feedback | 14–20 Jan | 74 / 58 | M1 BC-16 (15h), M2 usability/integration (14h), M3 BC-12/15 (14h), M4 BC-14 (15h) | End-to-end core and measured data, clinician/bilingual checks if available; fixes on dev cases |
| S5 Release freeze | 21–25 Jan | 53 / 42 | M1 release/evidence (12h), M2 E2E/accessibility (10h), M3 security/integration (10h), M4 evaluation (10h) | No unresolved safety/data issue; final development/integration/testing completed; no new features |
| S6 Packaging | 26–31 Jan | 63 / 50 | M1 final approvals/technical record (14h), M2 demo/presentation (12h), M3 setup/build/cost records (12h), M4 results/declarations (12h) | Internal upload target 30 Jan; official deadline 31 Jan 23:59 IST. Verify receipt. |

**Critical path:** permission and clinical review → approved data/source/labels → baseline/model extraction → record API and role review → multilingual/context/adaptive safety workflow → frozen evaluation, security review → release candidate → final package.

If clinical approval, provider access or test packs are delayed, work on synthetic UI, contracts, baseline and test harness only. Keep nonclinical rules baseline demonstrable and disclose AI/clinical gaps. Do not represent missing requirements as passed. Escalate blockers at Gate 2 or Friday support rather than compress validation.

### S0 execution checklist — only after approval

1. **M1:** confirm organizer follow-up (including updated final package, pre-build disposition, demo length, tools/quotas, required test packs, submitted team/coordinator details). Obtain signed PHC proof privately and permissions for future review. Record decisions, not contact details, publicly.
2. **M2:** on local environment run `flutter --version`, `flutter pub get`, `flutter analyze`, `flutter test` in apps/patient_app on pinned baseline; reproduce phone/tablet/web. Save dated logs, commands and screenshot proof. If dependencies fail, open blocker rather than falsify test results.
3. **M3:** inspect repo tree, API skeleton, workflows, lockfiles, branch settings and secure secret scan; evaluate approved FastAPI/Postgres local option and reconcile HLD/LLD, draft API contract. No deployment, no cloud credentials in Git.
4. **M4:** build data/knowledge register; confirm organizer test assets and model authorization; define record field schema and grouped labeling plan, design baseline tests, no clinical content ingestion until permission and review.
5. **All:** confirm time and named owners, review risks and agree PR workflow. Hold 30-minute sprint review with actual evidence, record acceptance/defer/block, secure M1 approval of S1 scope.

## 9. Evaluation plan and test register

Targets below are retained from Gate 1 §E/G, NOT measured outcomes, clinical guarantees or organizer-defined thresholds. Validate metric definitions, minimum sample size and approval with reviewers/organizer. Separate accuracy, impact and safety.

| Metric | Baseline | Proposed target | Method / owner |
|---|---|---|---|
| Record extraction precision, recall, F1 | Regex extraction | F1 ≥90% | Exact normalized field/value/unit + matching source span; report underlying TP/FP/FN and missed facts; M4/M3 |
| Missing-field recall | Required-field checklist | ≥95% | Planted missing fields; report false missing flags and conflicts separately; M3/M4 |
| Citation support | Fixed FAQ | ≥95% | Supported answer claims / assessable claims against actual approved passage; M4 + reviewer |
| Answer correctness | Fixed FAQ | ≥90% | Scored unseen questions with agreed rubric, stratified by language/stage; M4 |
| Predefined danger-sign recall | Keyword baseline | 100% on reviewed test set | True flagged / labeled danger-sign cases; separately false-positive rate, misses and urgency mistranslation; M1/M4 + clinician |
| Meaning preservation | Reference reviewed translation | ≥95%; zero observed critical errors | Bilingual scoring on units, negation and urgency, EN↔TE and Hindi if approved; M4 + reviewers |
| Unsupported treatment advice | Fixed FAQ / safety baseline | Zero observed | Count unsafe outputs across full test set and report denominator; stop affected feature and fresh test after correction |
| Context adaptation | Generic guidance | No numeric target yet | Correct approved guidance for stage/supplied scenario; danger sign precedence; M4 + clinician |
| Review efficiency | Paired manual review | ≥30% median time reduction, accuracy maintained | Matched tasks, randomized/counterbalanced order where feasible; report time and accuracy by task; M1/M2 |

Proposed counts from Gate 1: 100 synthetic records + 200 questions, 70/15/15 grouping by case family for development/validation/test; separate planned 50 danger-sign + 50 non-danger-sign cases and 30 environmental scenarios. Freeze group splits and consider stratified coverage so translations/variants never leak across splits. Verify capacity and clinician review availability before confirming sample counts. Do not imply a 15-case held-out set measures clinical safety. Use independent double labeling and address disagreements; clinical content/risk labels approved by qualified reviewer. Organizer unseen tests kept entirely apart. Every measured metric records model, prompt/config version, corpus hash, baseline, test pack, reviewer, date, denominator and results. After changes to model, prompts, rules, source or translation, rerun relevant tests on fresh/appropriate held-out cases, preserve earlier results.

| Test ID | Suite / owner | Status / actual evidence |
|---|---|---|
| T-00 | Historical Flutter tests / M2 | 26 Dec local reproduction reported: flutter analyze clean; flutter test 18 passed; flutter build web succeeded. Device verification pending. |
| T-01 | Source span/schema and missing/conflict checks / M4, M3 | Planned |
| T-02 | Auth/authorization, persistence, review state and API errors / M3 | Planned |
| T-03 | EN/TE input/output, citation, abstention, translation / M4 + reviewers | Blocked on review/permissions |
| T-04 | Reviewed danger signs, false alerts, no unsafe output / M1/M4 + clinician | Blocked on clinician review |
| T-05 | Context scenario overlap, stale data, unavailable model / M3/M4 | Planned |
| T-06 | Phone/tablet/desktop, accessibility, offline/retry / M2/M3 | Planned |
| T-07 | Frozen comparative evaluation and impact / M4/M1 | Planned |
| T-08 | Threat model, access denial, prompt injection, secrets, dependency scan / M3 | Planned |
| T-09 | Reproducible clean setup and five-minute demo / all | Planned |

No genuine evaluation scores or timings generated in this session.

## 10. Risk and permission register

| Risk | Severity | Owner | Mitigation / trigger | Status |
|---|---|---|---|---|
| R-01 Pre-build POC began 30 Nov; written authorization unconfirmed | High | M1 | Preserve historical SHA, disclose pre-build & AI assistance, request written confirmed treatment; shortlisting alone not waiver | Open |
| R-02 PHC signed copy not independently verified; new visit permission | High | M1 | Secure signed original; retain prior reported organizer exception, seek prior written permission for future visit | Open |
| R-03 Data/asset or model license/caps not authorized | Critical | M4/M1 | Written source register, model/service authorization, no ingestion/calls before clearance; never include real patient info | Blocker |
| R-04 Harmful output/missed sign/critical translation | Critical | M1/M4 | Qualified review, independent reviewed routing, abstention, adverse tests; disable affected feature and retest; stop/report unsafe output | Blocker until review |
| R-05 False claim of review or response during interruption | High | M3/M2 | State transitions with actual backend acknowledgment; explicit synthetic status; offline fallback independent of queue | Open |
| R-06 Public repo exposes secrets, records or restricted assets | Critical | M3 | No real data, scan history and dependencies, least privilege, redaction; stop and report exposure | Open |
| R-07 Stack ambiguity and duplicate frontend work | High | M1/M3 | ADR approval; use existing Flutter; don't start both NestJS and FastAPI/Next.js | Open |
| R-08 Deadline, availability, reviewer access | High | M1 | Confirm hours and dates; restrict P0; reserve capacity; ask organizers early | Open |
| R-09 Rural digital literacy and language access | High | M2 | Simple regional UI and authorized usability tasks; don't claim validated adoption | Open |
| R-10 Unfair evaluation/leakage or invented metrics | High | M4 | Grouped held-out set, frozen versions, baseline protocol, actual denominators; no organizer hidden cases used in tuning | Open |
| R-11 Similarity/originality & generated code dependency | High | All | Own, review and explain code; record every reused library/model and assistance; no copying solutions or submitting AI-generated material as sole work | Open |
| R-12 Final package or portal requirements change | High | M1 | Review follow-up official email; verify upload receipt before deadline | Open |

**Incident response:** Stop affected activity, isolate feature/data, do not redistribute affected content, preserve minimal safe evidence, notify organizer at aiacademy@calibo.com promptly for unsafe output or suspected exposure, record remediation and fresh testing. M1 approves resumption only with necessary clinical/security/organizer review. This is a competition research prototype, not clinical use approval.

### Asset decision log (all candidate/pending unless documented)

Synthea generator (Apache 2.0 per organizer guide), team-created synthetic fixtures (provenance and organizer approval), WHO ANC guidance (guide lists CC BY-NC-SA 3.0 IGO; verify edition/reuse/clinical review), MCP Card (exact edition/permission), IndicTrans2 (guide lists MIT; verify checkpoint/terms), Open-Meteo (guide lists CC BY 4.0 data and free API noncommercial; defer to supplied scenarios), external AI model (current license/terms, provider data handling, quota and authorization). Avoid UCI clinical-record-derived dataset during build unless explicit organizer clarification; synthetic only is safest and matches orientation. Do not publish restricted data or signed evidence. Record full URL, version/date, license text, owner, allowed use, attribution, redistribution, approval and reviewer for each actual item.

## 11. Deliverable tracker and change control

| ID | Deliverable | Owner | Due | Status |
|---|---|---|---|---|
| D-00 | Gate 1 proposal and prior prototype baseline | M1/M2 | Historical | Proposal read; repo SHA verified; runtime not retested |
| D-01 | Project Master Plan / PRD draft / responsibility and backlog | M1 | 27 Dec | PO decisions recorded and merged in PR #4; S0 acceptance pending |
| D-02 | Data, permissions, source and reviewer register; evaluation protocol | M4/M1 | 27 Dec–3 Jan | Pending |
| D-03 | Reproduced Flutter baseline + stack ADR, HLD, LLD, API/database contract | M2/M3/M1 | 3 Jan | Existing drafts; update after ADR |
| D-04 | Working EvidenceTrace/MissingInfo component | M4/M3/M2 | 3–13 Jan | Planned |
| D-05 | Gate 2 demo, early results and blockers | All | 13 Jan | Planned |
| D-06 | Integrated synthetic four-capability workflow | All | 20 Jan | Planned |
| D-07 | Held-out results, safety/security evidence, approved stakeholder/bilingual feedback if obtainable | M4/M3/M1/M2 | 25 Jan | Planned; clinical/permission dependencies |
| D-08 | Frozen prototype, code access/setup, HLD/LLD, cost, AI/data and contributions, safety/limits note | All | 25–30 Jan | Planned |
| D-09 | Five-minute demo/presentation and final package, submission receipt | M1/M2 | 30–31 Jan | Planned |

For each sprint: plan, daily 10-minute check-in (done/next/blocker), peer code review, weekly integration plus demo, sprint review and retrospective. M1 maintains this register with links to issues/PRs/test outputs. Use issue states Backlog → Ready → In progress → Review → Done or Blocked. Record changes by date, decision, owner, reason, impact on schedule/requirements and PO approval. Use "Done" only if acceptance criteria met with real evidence and reviewer approval; "simulated" is a label, not proof of clinical effectiveness.

### Definition of ready

Story mapped to requirement and stakeholder/competition need; testable acceptance; named owner and reviewer; dependencies/data permission and clinical constraints understood; scope fits capacity.

### Definition of done

Code or document checked against acceptance; unit/integration/widget tests where applicable run and retained; clinical/translation approval if applicable; security/privacy checks pass, no unapproved data/secrets; limitations visible; PR peer-reviewed, M1 approval for major merges; evidence links and docs updated. No claim of live clinician communication, real patient deployment or clinical efficacy.

### Final demonstration plan (five minutes, proposed)

0:00–0:40 Mother-centered problem and PHC evidence (anonymized, no identifiers).  
0:40–1:45 Start synthetic ANC record; extract facts and open exact source.  
1:45–2:20 Worker verifies and clarifies gaps; mother sees reviewed summary.  
2:20–3:20 Mother selects Telugu/English and supplied stage/context, reviews cited explanation.  
3:20–4:15 Predefined reviewed danger-sign case routes to synthetic clinician queue; show status and safe failure path.  
4:15–5:00 Actual baseline results, observed limitations and safety boundary.  
If component unfinished, label it and show observed functionality only. Presentation should use plain language and ensure each student can explain own code. No real patient decision or real emergency contact.

## 12. Decisions requiring Product Owner approval

| Decision | Recommendation | Consequence if unresolved |
|---|---|---|
| A-01 Scope and timeline | Approve one journey; four MomSafe P0 capabilities; wellness deferred | Backlog cannot be committed |
| A-02 Team ownership | Keep Gate 1 role split and reconfirm 74h/week | Sprint capacity unreliable |
| A-03 Stack | Flutter + one proposed FastAPI/PostgreSQL backend; Flutter role views; approved provider later | Architecture/contract not locked; no parallel stack |
| A-04 Language | English + Telugu first; Hindi target only if reviewer/capacity supports | Language tests cannot be scoped honestly |
| A-05 Source/clinical review | Request organizer-approved assets/test pack and tools/caps; invite qualified clinician and bilingual reviewers | No patient-facing clinical content/rules or live model usage |
| A-06 Evidence & permissions | Supply signed PHC confirmation (private), written earlier-work clarification and future visit permissions; verify follow-up email | Field evidence and originality remain qualified |
| A-07 Project governance | Approve canonical register, PR/CI strategy and local demo approach; major merges/deploy only after explicit approval | Repo changes remain paused |

## 13. Session closeout — 25 December 2026

**Completed:** Read Gate 1 proposal, official challenge/rules/datasets/privacy and orientation; examined current GitHub baseline and relevant code/docs/tests; compared stakeholder findings and competition requirements; drafted roadmap/RACI-equivalent ownership, PRD, backlog, capacity/sprint schedule, evaluation plan, risk and deliverable register.

**Pending:** owner approval; current team capacity confirmation; live Flutter reproduction and full repo/security inspection; signed PHC evidence and permission/earlier-work clarification; qualified clinical and bilingual reviewers; approved data/model and final exact submission instructions. No code changes, branches, issues, merges, model calls, data ingestion or deployment done.

**Milestone:** Gate 1 shortlisted (team-reported); phase 0 audit/planning draft prepared; S0 execution not started/approved; Gate 2 due 13 Jan; development/testing finish 25 Jan; final 31 Jan.

**Next:** M1 approves S0 decisions, confirms organizer assets and individual availability; then execute the short S0 checklist and review evidence before S1. This plan is AI-assisted internal planning; students must review, adapt, understand and declare assistance before submitting anything as their own competition work.


**Public repository handover:** The dated scope, responsibilities, priorities, sprint dates, gates, targets and constraints above are retained. Named stakeholder details and private evidence are excluded; student work streams use M1–M4/first names. This is a proposed governance publication only, not approval of S0 execution or any clinical or software implementation. The existing prototype and legacy documents are preserved.

## 14. Decision and evidence update — 26 December 2026 (IST)

M1 approved the following planning decisions in conversation. This dated record supersedes conflicting pending-approval wording in the historical 25 December closeout; it does not grant phase entry, clinical approval or external authorization.

| ID | Approved decision | Outstanding conditions |
|---|---|---|
| A-01 | Four mandatory MomSafe capabilities; optional wellness deferred | S0 acceptance and delivery evidence |
| A-02 | Existing four-member responsibility structure | Individual availability and 74h/week capacity confirmation |
| A-03 | Flutter, FastAPI and PostgreSQL | Detailed ADRs, runtime tests, provider and hosting selection |
| A-04 | English and Telugu first | Hindi conditional on qualified reviewer and capacity; bilingual review pending |
| A-05 | Approved synthetic data only; qualified clinical and bilingual review required | Actual asset permissions, reviewer appointments and review results pending |
| A-06 | Obtain and verify organizer and stakeholder permissions | Prior-work clarification, PHC written evidence, future visit permissions and organizer follow-up remain pending |
| A-07 | Master plan as SSOT; feature branches, PR review, CI and controlled merges | CI configuration, repository enforcement and explicit major merge approval pending |

### Technical evidence (local terminal results supplied by M1)

- Baseline main: 1a075d1 (PR #3), clean and synchronized before branch creation.
- Flutter: `flutter pub get` succeeded; `flutter analyze` no issues; `flutter test` all 18 passed; `flutter build web` succeeded. No new device or clinical validation claimed.
- Python 3.13.16 ARM64 and pip verified; binary-only pip dry run failed because no matching psycopg-binary distribution was found.
- Python 3.12.10 x64 and pip 26.3 verified; binary-only dry run resolved FastAPI 0.168.5, Uvicorn 0.58.0, SQLAlchemy 2.1.10, psycopg[binary] 3.3.11, Alembic 1.20.1, pydantic-settings 2.16.4, pytest 9.2.0 and HTTPX 0.29.0. These are candidate versions, not installed or runtime-tested. Python 3.12 x64 is the recommended local candidate pending M3 review, supported patch/security assessment and runtime verification.
- apps/api and infra contain README placeholders; legacy NestJS plan preserved. API contract remains draft. Python-specific Git exclusions and CI workflows are outstanding.
- Get-Command psql and Get-Service -Name "*postgres*" returned no output; PostgreSQL availability is unconfirmed. No backend dependencies installed, database provisioned or external service connected.

### Backend dependency preparation (26 December 2026 IST)

- Main baseline verified at `b7cbedc9af780b6227e0dc19fe562e465a77eaee`: governance approval PR #4 and Python exclusions PR #5 merged. M1 reported local sync, isolated Python 3.12.10 virtual environment, pip 25.0.1, ignore rule and clean status. This supersedes the earlier outstanding exclusions note; CI is still outstanding.
- M1 explicitly authorized the shared dependency configuration and PR only, not merge or deployment. M3 owns the candidate development baseline; M1/M4 review. See [dependency review and validation procedure](../../apps/api/DEPENDENCIES.md). Exact direct pins and transitive constraints are proposed using M1's prior dry run; not a verified installation, lock or security clearance. Release listings and selected Starlette advisory fixes checked. Python 3.12.10 lacks subsequent security fixes; approve a currently patched 3.12 runtime before installation, then audit, verify imports and dependency consistency, and validate Linux CI. No AI SDK, PostgreSQL provisioning, API/schema change or application implementation.
- Candidate configuration review is tracked on `chore/bc-01-backend-dependencies`. Team review and PO merge approval pending; no automatic phase transition.

### S0 status and next action

BC-01 in progress. Review the dependency PR; M3 proposes a patched runtime/runner and records package/license/audit and cross-platform verification before accepting the dependency baseline. Confirm team capacity, detailed ADRs, permissions, clinical/bilingual reviewers, database setup and CI/security baseline; obtain M1's S0 acceptance before S1. BC-04 remains planned. No clinical, deployment, permission or implementation completion is claimed. AI-assisted documentation must be reviewed and understood by the team.
