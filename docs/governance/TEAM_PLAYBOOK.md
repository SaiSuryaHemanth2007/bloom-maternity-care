# Team playbook — one plan, four work streams

**Status:** Proposed operating agreement (v0.1). Owners and weekly hours remain the previous Gate 1 plan, to be reconfirmed by the Product Owner. See the [full responsibility matrix](MASTER_PLAN.md#5-organization-and-responsibility-matrix) and [sprints](MASTER_PLAN.md#8-sprint-and-milestone-plan).

## Ownership and interfaces

| Work stream | Primary ownership | Handoff | Reviewer |
|---|---|---|---|
| M1 — Hemanth | Product Owner, architecture, stakeholder/permissions, integration, safety coordination, release | Approved BC-ID, ADR, acceptance criteria, review decision; no clinical authority | Team peers; qualified reviewers where relevant |
| M2 — Vinay | Existing Flutter app, adaptive design, accessibility, localization UI and frontend QA | Client request/response types, loading/error states, screenshots and actual widget/device evidence | M1/M3 |
| M3 — Bhavya Sri | Backend, persistence, API contract, server authorization, security, integration QA and DevOps | Versioned OpenAPI draft, schema/migrations, synthetic test setup and negative-access evidence | M1/M4 |
| M4 — Rupa Sri | AI/data, source inventory, baseline extraction, retrieval and evaluation | Versioned labels, approved corpus manifest, model adapter input/output, benchmark and failure evidence | M3 and qualified clinical/bilingual reviewers |

## Shared handoff rules

- M1 approves S0 requirements and ADRs first; no new implementation simply because a draft exists.
- M3 and M4 agree field codes, types, unit/unknown/conflict conventions, source span and evaluation schema. M2 and M3 agree API contract and mocked error states before integration.
- M4 and M1 arrange data/model approvals and qualified reviewers; M3 integrates the independent safety path before routine generation, M2 displays truthful state and approved content. Clinical judgement remains with qualified professionals.
- If backend/AI contracts change, open a change proposal and notify dependent owners before coding. Do not silently rename a field, endpoint, route, theme, table or feature.
- One shared implementation per interface. Create issue ownership before claiming a task. While blocked, agree a standalone approved task (e.g. test harness or nonclinical UI contract) rather than creating a second architecture.
- M1 schedules a short daily check-in, one weekly integration/demo, sprint review/retrospective, and records the result in the canonical register. Update actual hours and bottlenecks, not invented completion percentages.
- The competition judging criteria and 13/25/31 January milestones determine priorities: one complete evaluated synthetic journey before optional logging/trackers.

## Common prompt for every AI session

Copy the following and fill the placeholders. Share the *reviewed* repository docs or a pinned checkout if the assistant cannot access the repo. Separate AI chats do not automatically synchronize; the current approved Git repository and issue are authoritative.

```text
You are assisting Team Bloom Care, DIET, for MediQuest AI 2027 / MomSafe.
Repository: https://github.com/SaiSuryaHemanth2007/bloom-maternity-care
Team Lead / Product Owner: Sai Surya Hemanth Sanapathi.

Read AGENTS.md, CONTRIBUTING.md, docs/governance/README.md,
MASTER_PLAN.md and the relevant scoped technical document and existing code
at the approved base commit. If unavailable, request the files.
Confirm my role, issue, BC-ID, sprint, branch, base SHA, dependencies,
acceptance criteria and current approval. Do not infer missing decisions.
Work only on the assigned task. Preserve the existing Flutter design, code,
configuration and interfaces. Do not change stack, API/schema, scope,
clinical policy or shared design without an approved change decision.
Approved synthetic data only; no identifiable patient details or secrets.
No unreviewed diagnosis, prescribing, advice or risk classifications;
reviewed safety rules precede AI, with honest abstention and simulated
review. Never claim real clinician delivery or clinical effectiveness.
Verify actual tests, document limitations, and produce a handover with
changed files, commit/PR, actual results, blockers and next step.
Do not merge major changes or deploy without Product Owner approval.

My role: [M1/M2/M3/M4]
Issue and BC-ID: [issue URL / BC-ID]
Sprint: [S0–S6]
Branch and agreed base SHA: [branch / SHA]
Assigned outcome and acceptance criteria: [from approved issue]
Relevant decision/permission status: [approved / pending / blocked]
```

### M1 — Product Owner / architecture

Add to the common prompt: "Help me maintain the master register, resolve conflicting proposals, prioritize mandatory capabilities, coordinate qualified review and permissions, review PR evidence and prepare phase exit decisions. Do not approve changes or clinical policies on my behalf. Keep the actual repo baseline and submission dates visible."

### M2 — Flutter / UI-UX

Add: "Inspect the existing apps/patient_app before edits. Retain Bloom welcome/theme and adaptive role screens. Work through agreed client contracts, never hard-code success or use role selection as authorization; use mock data only when clearly labeled. Verify phone/tablet/web and accessibility or describe unrun checks. Do not create another frontend or modify server schema."

### M3 — Backend / QA / DevOps

Add: "Work on the approved backend contract and schema only. Keep synthetic role and assignment access server-side, use transactional persistence and idempotency, preserve source history, handle error states and test unauthorized access. Review M4 adapter boundary with M4. No live data, credentials, hosted deployment or stack migration without approval."

### M4 — AI / data

Add: "Build only with organizer-permitted synthetic examples, model and reviewed/licensed content. Agree record and provenance schema with M3. Create baseline and test splits grouped by case family. Evaluate grounded facts, citation support, abstention, translation, missed danger signs and unsupported advice; freeze test manifests, record denominators and actual failures. Never invent medical labels, clinical thresholds or results. Get qualified reviewer approval before health content/rules."

## Session handover template

```text
Date/time (IST):
Member / role:
Sprint / BC-ID / GitHub issue:
Approved base SHA and working branch:
Current milestone:
Completed work (only verified):
Files changed and rationale:
Commit / PR link:
Commands run and actual results (include failures / not run):
Acceptance criteria met / unmet and reviewer:
API / schema / data / safety dependency impact:
AI assistance and artifact permissions:
Pending work:
Blockers:
Decisions requiring M1 / professional review:
Next recommended action:
Master-register row updated or proposed:
```

## Decision record template

Use a new ADR/change entry in the master plan rather than making an untracked change:

```text
Decision ID and date:
Proposer and affected BC/FR/ADR IDs:
Current approved behavior / version:
Requested change:
Alternatives and reasons:
Security, privacy, clinical, data and schedule impact:
Affected owners/contracts/tests:
Required reviewer/organizer approval:
Decision (pending/approved/rejected/deferred):
Approver, date, evidence/PR:
```

This playbook is documentation. It does not grant GitHub access, establish branch protections, create an actual Projects board or approve new implementation.
