# Bloom Maternity Care

Bloom is a concept for a multilingual pregnancy and postpartum care companion with a patient app and a separate care-team portal.

> **Prototype only:** This repository contains design prototypes and a starter structure, not a medical product. It does not provide medical advice, clinical monitoring, emergency dispatch, bookings, or real clinician communications. Do not enter real patient information.

## What is included

- `pregnancy-care-app.html` — responsive, clickable UI concept for patients and care teams.
- `pregnancy-care-architecture.html` — proposed system architecture and phased delivery plan.
- `bloom-login-design-preview.html` — responsive conceptual welcome and demo-role selection design.
- `apps/patient_app/` — Flutter foundation with a responsive synthetic-record review demo; see its README for run instructions and limitations.
- `docs/hld.html`, `docs/lld.html`, `docs/system-flow.html`, and `docs/references.html` — browser-readable design, workflow, and source views.
- `docs/team-recruitment.html` — printable/shareable flyer for recruiting four teammates.
- Starter documentation and app folders for a future Flutter patient app, Next.js care portal, and NestJS API.

The Markdown sources are in [`docs/`](docs/README.md): [HLD](docs/hld.md), [LLD](docs/lld.md), [end-to-end flow](docs/system-flow.md), [references](docs/references.md), [clinical safety](docs/clinical-safety.md), and [product scope](docs/product-scope.md).

## Suggested repository structure

```text
bloom-maternity-care/
├── apps/
│   ├── patient_app/                 # Flutter: Android, iOS, responsive web
│   │   └── lib/
│   │       ├── app/                 # routing, theme, app setup
│   │       ├── core/                # auth, networking, storage, localization
│   │       └── features/            # tracker, appointments, wellness, AI, SOS
│   ├── care_portal/                 # Next.js: nurse/doctor web workspace
│   │   └── src/
│   │       ├── app/
│   │       ├── components/
│   │       └── features/            # queue, appointments, records, messages
│   └── api/                         # NestJS modular backend
│       └── src/
│           ├── modules/             # identity, consent, care, records, AI, audit
│           ├── database/            # migrations and seeds
│           └── jobs/                 # reminders and background processing
├── packages/
│   └── api-contract/                # OpenAPI specification and generated clients
├── clinical-content/                # approved source inventory; no unreviewed advice
├── docs/                            # scope, architecture, safety requirements
├── infra/                           # local and deployment configuration
├── .github/workflows/               # CI workflows
├── pregnancy-care-app.html
├── pregnancy-care-architecture.html
├── .env.example
└── README.md
```

See the app-specific README files before adding implementation code. The backend should start as a modular monolith; keep AI/RAG behind a server-side module and do not expose model-provider secrets to clients.

## Initial build order

1. Define clinical ownership, user research, privacy requirements, and supported launch region.
2. Build identity, consent, pregnancy profile, appointment booking, and care-team request handling.
3. Add secure document sharing, patient-reviewed visit summaries, and offline emergency contacts.
4. Pilot clinician-reviewed content, mood support, and source-cited RAG with explicit human escalation.
5. Consider condition-specific tracking and external health-record integrations only after clinical and local regulatory review.

## Development safety

- Use synthetic data only in development, tests, screenshots, and issues.
- Never commit `.env` files, API keys, patient records, or identifiable medical documents.
- Keep health data private; do not add advertising trackers or sell reproductive-health data.
- Treat all displayed clinical information and alerts as requiring qualified clinical review before deployment.
