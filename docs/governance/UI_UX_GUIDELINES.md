# UI/UX Design Blueprint

**Bloom Care · MediQuest AI 2027 · v0.1 · 25 December 2026 · draft for approval**

Competition-scoped engineering reference derived from the existing v0.1 document pack. [Master plan](MASTER_PLAN.md) governs task status, approvals and decisions. This does not replace the historical broader product documents or establish a deployed API, database, clinical protocol, or completed implementation. If anything conflicts, stop and raise a change proposal with M1.

## 1. Design direction

> Preserve the existing Bloom Clinical visual direction. Improve the actual Flutter screens rather than redesigning the product.

| Design token | Value / usage |
| --- | --- |
| Primary | Navy #123047: titles, navigation and strong text. |
| Action | Teal #087F8C: primary actions and selected controls. |
| Surface | Aqua #DDF2EF and cool white #F5F7FA: gentle grouping, readable contrast. |
| Typography | Inter; consistent hierarchy, large controls, uncluttered cards. |
| Safety | Distinct readable status text plus color and icon; no color-only warnings. |

| Mother | Frontline worker | Clinical professional |
|---|---|---|
| Reviewed summary | Source-linked facts | Synthetic queue |
| Ask Bloom | Missing / conflicting information | Original source |
| Approved source | Verify or clarify | Review decision |
| Request status | Save review | Acknowledge status |

Conceptual views only, not screenshots or actual rendered implementation.


*Conceptual mobile screen schematics for planned features. Not emulator screenshots or evidence of implementation.*

The prior responsive onboarding and three demo-role views exist. The actual prototype uses fixtures and local review; its screens can evolve into the designs above after the backend is connected.

## 2. Screen inventory and flow

| Screen | Role / goal | Key states and components |
| --- | --- | --- |
| U-01 Welcome | All / accessible entry | Language selector, demo notice, synthetic sign-in after auth integration. No role-picker security claim. |
| U-02 Mother overview | Mother / understand care | Verified summary, missing/pending markers, source links and questions; no risk score. |
| U-03 Record source | Worker / inspect facts | Document lines with selected source span, value/unit, draft/verified/conflict. |
| U-04 Clarification | Worker / resolve missing details | Unknown value, reason and review events; preserve source and correction history. |
| U-05 Companion | Mother / ask preferred language | Question, output locale, approved citations, abstention, context and status. |
| U-06 Context | Mother / supplied scenario | Stage from record, scenario source/freshness; no inference or dismissal of concern. |
| U-07 Review queue | Clinician / review flagged items | Assigned synthetic requests, evidence and acknowledgement; cannot select an unassigned case. |
| U-08 Failure and history | All / know what happened | Offline, pending, persisted, acknowledged and reviewed clearly distinguished. |

### Responsive layout

Phone: bottom navigation or sequential views, one primary action and readable cards. Tablet: side navigation and source/review split when space permits. Web: responsive role workspace with side-by-side document and fact review. Keep the same components and information architecture.

*Trace: FR-01 to FR-07 and BC-05 to BC-12.*

## 3. Accessibility and usability validation

| Design concern | Acceptance test |
| --- | --- |
| Language | English/Telugu navigation and reviewed content; user chooses response language; Hindi conditional. Test long labels, wrapping, fonts, numbers, units and negation. |
| Digital literacy | Use plain action labels, guided onboarding, obvious status and touch targets; validate with synthetic tasks and permission. |
| Layout | Use responsive layout tests at representative phone/tablet/desktop widths; verify no clipping and keyboard navigation. |
| Safety | Never rely on color alone; reviewed escalation before routine answer; explain unavailable guidance and no actual service delivery. |
| Connectivity | Visible loading/timeout/offline states; retain recoverable nonurgent draft; distinguish unsent from received; do not show fake success. |
| Privacy | No real account or patient records; no unsanctioned identities in screenshots; authorized, scoped views. |

### UX deliverables

M2 maintains component inventory and screen states, captures actual emulator/web images after implementation, and publishes accessibility/device-test results. M1 owns stakeholder feedback and approval; M3 verifies role checks; M4 and clinical/bilingual reviewers verify displayed source material and translation meaning.

### Optional features

Manual nutrition, hydration, activity and reminder views are P1 only. They must not provide universal medical targets or personalized advice without qualified review. Do not add wellness screens while mandatory flows remain unsafe or incomplete.

*References: S1 C/D/F; S2 build checklist; S5 Flutter demo and localization; S6 BC-05/08/10/12/16/18.*

See the [SRS source register](SRS.md#source-register) for the engineering-pack source labels; the master plan has its own detailed source ledger.
