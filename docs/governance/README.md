# Bloom Care | MediQuest development governance

**Version:** 0.2 · **Baseline date:** 25 December 2026 (IST) · **Status:** PO decisions recorded 26 December; S0 acceptance pending  
**Competition:** MediQuest AI 2027 — MomSafe · **Institution:** Dhanekula Institute of Engineering and Technology (DIET)  
**Repository baseline:** `516ddfb54e05248aa0d995b28025a48d8f25b153`

This is the proposed shared engineering workspace for all four team members and their AI assistants. It preserves the original Flutter prototype and every pre-existing file. The previous broader concept documents in [docs](../README.md) remain unchanged; the documents below describe the **competition-scoped plan**, not a replacement application implementation. Approved stack: Flutter, FastAPI and PostgreSQL; detailed ADRs and provider decisions remain pending.

## Start here

| Document | Use |
|---|---|
| [Repository AI instructions](../../AGENTS.md) | Read before every AI-assisted task |
| [Contribution process](../../CONTRIBUTING.md) | Issues, branches, PRs, verification and review |
| [Master plan and delivery register](MASTER_PLAN.md) | Canonical scope, roles, roadmap, backlog, risk, approval and status records |
| [Team playbook](TEAM_PLAYBOOK.md) | Role-specific prompts, coordination and handover |
| [SRS](SRS.md) | Functional and nonfunctional requirements draft |
| [High-level design](HLD.md) | Module boundaries and candidate architecture |
| [Low-level design](LLD.md) | Module contracts and safe state transitions |
| [Database design](DATABASE_DESIGN.md) | Proposed schema, relationships and validation |
| [API contract](API_CONTRACT.md) | Proposed endpoint/response design; no binding implementation yet |
| [UI/UX guidelines](UI_UX_GUIDELINES.md) | Preserve existing design; planned role screens and accessibility |
| [Responsible AI and testing](AI_SAFETY_POLICY.md) | Safety gates, data permissions, evaluation and incident response |

## Single source of truth

Update the relevant master register section rather than creating multiple live copies of the same data.

| Register | Canonical section |
|---|---|
| Current baseline and gaps | [§3](MASTER_PLAN.md#3-current-state-engineering-audit-and-gap-analysis) |
| Requirements | [§4](MASTER_PLAN.md#4-competition-mvp-requirements-draft-prd) (technical view: SRS) |
| Team ownership | [§5](MASTER_PLAN.md#5-organization-and-responsibility-matrix) |
| Architecture decisions | [§6](MASTER_PLAN.md#6-architecture-decision-register-proposed-not-approved) |
| Product backlog | [§7](MASTER_PLAN.md#7-prioritized-product-backlog-single-source-of-task-status) |
| Sprint roadmap | [§8](MASTER_PLAN.md#8-sprint-and-milestone-plan) |
| Testing results and evaluation | [§9](MASTER_PLAN.md#9-evaluation-plan-and-test-register) |
| Risks and permissions | [§10](MASTER_PLAN.md#10-risk-and-permission-register) |
| Deliverables and change control | [§11](MASTER_PLAN.md#11-deliverable-tracker-and-change-control) |
| Approval decisions | [§12](MASTER_PLAN.md#12-decisions-requiring-product-owner-approval) |
| Session status and next actions | [§14](MASTER_PLAN.md#14-decision-and-evidence-update--26-december-2026-ist) (historical closeout: §13) |

## Implementation milestones

| Date (IST) | Goal |
|---|---|
| 25–27 Dec 2026 | S0 — approval, ownership, permissions, baseline reproduction |
| 28 Dec–3 Jan | S1 — foundation and source-linked extraction |
| 4–10 Jan | S2 — multilingual, context and reviewed synthetic escalation integration |
| 11–13 Jan | S3 — Gate 2, working component and early actual results |
| 14–20 Jan | S4 — validation and authorized synthetic stakeholder feedback |
| 21–25 Jan | S5 — test and freeze |
| 26–31 Jan | S6 — package, demo and final submission |

These match the planning baseline; later changes require an approved decision record. See §14 for recorded PO decisions and reported local test evidence. Documentation alone does not establish implementation, clinical review, merge, deployment or final submission.

## Public-repository boundary

The full engineering plan is included; named stakeholder attribution, private interview material, signatures, contact details and restricted attachments are not published. Field findings remain qualitative and qualified. Student role IDs and first names identify work streams; confirm collaborator usernames privately. Preserve the original private evidence separately. The master plan's baseline is a dated historical assessment, not a continuously refreshed Git status check. Clinical, data and model decisions remain pending.
