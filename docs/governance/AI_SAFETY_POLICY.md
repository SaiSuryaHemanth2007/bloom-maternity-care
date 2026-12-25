# Responsible AI and Testing Plan

**Bloom Care · MediQuest AI 2027 · v0.1 · 25 December 2026 · draft for approval**

Competition-scoped engineering reference derived from the existing v0.1 document pack. [Master plan](MASTER_PLAN.md) governs task status, approvals and decisions. This does not replace the historical broader product documents or establish a deployed API, database, clinical protocol, or completed implementation. If anything conflicts, stop and raise a change proposal with M1.

## 1. Data and model governance

> Competition development uses approved synthetic records only. Do not use actual or identifiable patient information, photographs, hidden organizer tests for tuning, or unapproved content.

| Asset | Proposed use / permission status |
| --- | --- |
| Synthea / synthetic fixtures | Candidate generator or team-authored cases. Guide lists Apache 2.0 for Synthea; verify exact version, attribution and organizer approval. |
| WHO ANC / MCP Card | Candidate guidance and record-field model. Confirm edition, actual reuse terms and clinician review before ingestion. |
| Translation | IndicTrans2 candidate; verify checkpoint license/terms. EN/TE first; bilingual review. |
| Weather/location scenarios | Use supplied approved fictional scenarios; no geolocation or individual risk prediction. |
| AI provider | Exact version and authorization pending. Verify data processing, service terms, compute cap and cost. No real data. |

### Evaluation design

Gate 1 proposes 100 synthetic records and 200 questions, grouped by case family with 70/15/15 development/validation/test split; separate proposed 50 danger-sign, 50 non-danger-sign and 30 environmental cases. Counts are proposed, not available data. Confirm feasibility, labels and rights. Independently label and adjudicate; qualified clinician approves escalation labels, bilingual reviewers check meaning. Freeze hashes, versions and held-out sets; keep organizer tests out of tuning.

Track source ID, edition/version, URL, license, allowed use, redistribution, origin, permission and reviewer/date; quarantine everything pending. Log only synthetic safe IDs and aggregate metrics.

*Sources: S1-E, S2 build/test safety, S3, S4 dataset references and rules, S6 risk register.*

## 2. Baselines and target metrics

| Metric / baseline | Gate 1 target | Measurement |
| --- | --- | --- |
| Extraction / regex | >=90% F1 | Match normalized field/value/unit and correct source span; TP/FP/FN. |
| Missing recall / required-field checklist | >=95% | Detected planted gaps / all planted gaps; false flags separately. |
| Citation support / fixed FAQ | >=95% | Supported answer claims / assessable claims. |
| Answer accuracy / fixed FAQ | >=90% | Reviewer rubric; per language and stage. |
| Danger-sign recall / keyword | 100% on reviewed set | Flagged true cases / labeled cases; false alerts and misses. |
| Translation / reviewed reference | >=95%, zero critical errors | Meaning, units, urgency and negation, per language. |
| Unsupported treatment advice | Zero observed | Report count and denominator; no claim of proof of clinical safety. |
| Review efficiency / manual | >=30% median time reduction | Paired synthetic tasks with accuracy maintained; no local time baseline yet. |
| Context / generic guidance | No numeric target set | Approved scenario response, missing/stale and overlap tests. |

Results are unavailable. Record actual numerator/denominator, test pack and version, model/prompt/source/rule configuration, reviewer, date and failures. Compare on the same cases. Record missed facts, unsupported advice and missed danger signs as separate metrics; do not invent benchmarks.

*Targets are engineering goals on synthetic cases, not clinical safety or effectiveness claims.*

## 3. Safety gates and test matrix

| Test suite | Acceptance / evidence |
| --- | --- |
| T-00 Baseline | Reproduce existing Flutter tests/analyze; historical 18 reported, not rerun. |
| T-01/02 Extraction and API | Exact spans, unknown/conflict, persisted correct states; unauthorized case denial. |
| T-03/04 Language and safety | Qualified review of evidence and rules; unseen cases, negation, spelling and unsupported treatment prompts; no clinical thresholds invented. |
| T-05/06 Context and resilience | Warning-sign priority; stale/missing scenario; no false success during network/provider failure; responsive/accessibility. |
| T-07 Impact | Frozen baseline comparison and permission-based paired synthetic staff tasks; disclose sample size and limitations. |
| T-08/09 Security and release | Threat model, injection, secret/dependency scan, log minimization, clean installation and honest five-minute demo. |

### Incident and release policy

Safety rules run before routine generation, and approved urgent guidance remains independent of model/network. If the rule/config, reliable evidence or reviewer approval is unavailable, abstain or disable affected health feature; do not invent advice. Use safe synthetic clinician review, never claim real delivery or emergency dispatch.

If output is unsafe or data may be exposed, stop affected activity, isolate it, preserve minimal safe evidence and notify aiacademy@calibo.com promptly. Fix on development data and rerun appropriate fresh tests. Do not release an affected feature with unresolved critical failures. Obtain PO plus qualified review as applicable.

*Clinical and bilingual reviewers are not yet confirmed. Prior PHC support was informal and is not clinical validation. References: S1 E/F/G/J, S2 slide build safety, S3, S4, S6.*

See the [SRS source register](SRS.md#source-register) for the engineering-pack source labels; the master plan has its own detailed source ledger.
