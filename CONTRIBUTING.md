# Contributing to Bloom Care

Read [AGENTS.md](AGENTS.md) and [the governance index](docs/governance/README.md) first. These PO-approved operating rules (A-07) preserve the existing codebase; they do not configure GitHub settings or authorize new product scope.

See [the dated decision record](docs/governance/MASTER_PLAN.md#14-decision-and-evidence-update--26-december-2026-ist) for approved scope and stack. S0 acceptance, CI enforcement and external permissions remain pending.

## Workflow

1. **Plan:** M1 approves sprint scope and assignment. Search existing issues/PRs and the [master plan](docs/governance/MASTER_PLAN.md#7-prioritized-product-backlog-single-source-of-task-status). Agree the BC-ID, owner, reviewer, acceptance criteria and shared-file dependencies before coding.
2. **Sync:** check your working tree; retain any uncommitted work; fetch the approved base and inspect its SHA. Do not discard someone else's work. Prefer one task per branch.
3. **Create a branch** after the task and base are confirmed, e.g. `feature/BC-05-flutter-integration`. Example (for a clean working tree; verify branch names first):
   ```powershell
   git status
   git fetch origin
   git switch main
   git pull --ff-only origin main
   git switch -c feature/BC-05-flutter-integration
   ```
   If main differs from the agreed base, or the feature depends on an unmerged PR, confirm the integration strategy with M1 rather than silently changing base.
4. **Develop:** implement just the acceptance criteria. Coordinate schema/API changes via design review before dependent implementation. Keep the existing Bloom visual system and module layout. No direct AI calls from Flutter. Never use real patient data.
5. **Verify:** for existing Flutter changes, use the app README (`cd apps/patient_app`, `flutter pub get`, `flutter analyze`, `flutter test`); record SDK and actual outputs. Run targeted device/manual tests if applicable. For future backend/data/AI modules, use their approved setup and test instructions, only after approval. No test-suite or clinical success claim without evidence.
6. **Commit:** explicitly stage intended files, review `git diff --cached` and `git diff --check` before committing. Use small commits such as `feat(record): add source-span validation (BC-06)`, `test(api): verify assignment denial (BC-04)` or `docs(governance): document approved scope (BC-01)`.
7. **Push:** `git push -u origin feature/BC-05-flutter-integration` (use your actual branch). Open a PR targeting main or an approved dependency branch; reference issue and BC-ID; do not force-push or merge your own major changes.
8. **Review:** assigned peer checks diff, tests, interface compatibility and security. Clinical/bilingual reviewers check health content as required. M1 approves major merges and phase transitions. If unresolved blockers exist, leave PR open/draft and document what is missing.
9. **Record:** update the master-plan task/test/decision rows with actual evidence and closure decision. Daily handover: done, pending, blockers, approval requests, next step, milestone status.

## Pull-request checklist (copy into the PR)

- [ ] BC-ID, issue, sprint, owner, reviewer and base SHA identified
- [ ] Scope and acceptance criteria mapped; dependencies reviewed
- [ ] No unrelated UI, config, dependency, schema or code changes
- [ ] No real patient information, keys, restricted data or permission bypass
- [ ] Actual validation commands/results and known failures recorded
- [ ] Accessibility/language/security/safety checks as applicable
- [ ] Clinical/bilingual approval recorded if health behavior changes
- [ ] Data/model provenance and AI assistance declared where applicable
- [ ] Master register or relevant technical draft updated via review
- [ ] Team Lead approval obtained for any major merge/deployment

## Issue template (copy into the issue)

**Title:** `[BC-ID] Outcome`  
**Sprint / priority:**  
**Owner / reviewer:**  
**User need and linked requirement:**  
**Dependencies and risks:**  
**Implementation steps:**  
**Acceptance criteria:**  
**Verification commands and evidence path:**  
**Out of scope:**  
**Status and next action:**  

## GitHub Projects setup (proposed, not configured by this change)

Use one project with fields BC-ID, priority, sprint, owner, due date, status and evidence. Use Backlog/Ready/In progress/Review/Blocked/Done; keep Deferred as a priority/scope state. Create only one issue per approved BC-ID and avoid duplicates. Link each PR to its issue. M1 confirms the real GitHub usernames, collaborators, project access and branch protection/required checks before enforcement; no settings or deployments change as a side effect of documentation.

Use GitHub Issues for task discussion/evidence; the master register records the agreed planning status, with issue/PR links. If the Excel tracker is used, treat it as a synchronized management view, not a parallel authority. Keep signed stakeholder evidence and restricted artifacts in authorized private storage only.
