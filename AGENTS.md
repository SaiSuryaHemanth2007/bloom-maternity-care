# Bloom Care — shared contributor and AI instructions

**Scope:** Entire repository. **Project:** MediQuest AI 2027 / MomSafe. **Owner:** Team Lead (M1), Sai Surya Hemanth Sanapathi. **Baseline:** 25 Dec 2026, v0.2 (PO decisions recorded 26 Dec; S0 acceptance pending).

## Read before working

1. Open [the governance index](docs/governance/README.md), then the [master plan](docs/governance/MASTER_PLAN.md). Check the latest approved decisions, assigned BC-ID, sprint, owner, dependencies, acceptance criteria and current results.
2. Read the relevant existing application README and current code, including any more specific instructions. The current application is a Flutter synthetic demo; the legacy HLD/LLD describe a broader proposed product. Neither a design document nor an AI answer is evidence of a running implementation.
3. Confirm your branch, base SHA and assignment. If no issue or approval exists, ask M1 before implementation. If you cannot read the latest repository, request the relevant files or a pinned commit and stop before making conflicting changes.

## Decision and change authority

- The competition rules and safety boundaries override feature requests. The Product Owner approves scope, technical decisions, phase entry, major merges and deployment; clinical and bilingual approval cannot be substituted by the Product Owner or an AI.
- [MASTER_PLAN.md](docs/governance/MASTER_PLAN.md) is the approved canonical planning/status register. Amend its relevant row through a reviewed PR; do not maintain contradictory copies. The original Gate 1 proposal and existing source are historical evidence, not permission to expand scope.
- Flutter, FastAPI and PostgreSQL are approved in A-03. Detailed ADRs, shared role experience, model, retrieval/translation providers and hosting remain subject to review and approval. Python 3.12 x64 is a local candidate, not a runtime-verified dependency baseline. Do not choose a second stack, alter UI style or add features independently. The existing NestJS/Next.js design and files remain untouched.
- Requirements and engineering drafts are in [the index](docs/governance/README.md). If there is a conflict between a draft, code, API, schema, backlog or prior chat, record it as a change proposal; do not silently resolve it.
- No new work is marked complete just because a screen, mock, generated file or design exists.

## Competition safety and data

- Approved synthetic data only: no real or identifiable patient information, actual clinical records, real contact details, patient photographs, RCH/ABDM integrations, unapproved recordings or signed stakeholder letters in code, logs, issues, AI prompts or screenshots.
- Never diagnose, prescribe, set medical thresholds, estimate individual clinical risk or present generated medical advice as clinician-reviewed. Clinical rules and content require a qualified reviewer; bilingual content requires meaning/urgency checks. Independent reviewed escalation precedes routine AI, with abstention/disabled functionality when approval or evidence is missing.
- Do not claim that a real clinician received a request, a call was placed, or emergency services were dispatched. Demo role selection is not authentication. Review states must match persistence and acknowledgement in the synthetic system.
- Verify source/model license, organizer permission, data handling and limits before use. Do not tune on hidden organizer cases. Keep provider credentials server-side, out of source and logs.
- If an unsafe output or suspected exposure occurs, stop affected activity, preserve minimal safe evidence, report via the organizer channel in the [safety policy](docs/governance/AI_SAFETY_POLICY.md), then obtain appropriate review before resuming.

## Working agreement

- Use a BC-ID and one feature branch per assigned work item; keep diffs narrow. No direct push to main, force-push, major merge, dependency upgrade, migration, production service or deployment without M1 approval. No unrelated formatting/refactors, file moves or deletion.
- Preserve APIs/DB contracts and existing Flutter theme unless an approved ADR/contract change covers the modification. Coordinate any shared files before touching them. Do not commit .env files, secrets or restricted evidence.
- Review your own changes, run appropriate tests, record exact command and actual result (or why not run), cite PR/SHA and reviewer evidence. Never invent test results or stakeholder statements.
- All team members must review and understand AI-assisted contributions, document use and limitations, and declare assistance in the competition submission.
- End every session with the [handover template](docs/governance/TEAM_PLAYBOOK.md#session-handover-template). Update the appropriate master-plan row through review, not a private chat alone.

See [CONTRIBUTING.md](CONTRIBUTING.md) for branch, PR and verification process. These are instructions for all human contributors and AI assistants, not a substitute for actual access controls or clinical governance.
