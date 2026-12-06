# Bloom Flutter app

The shared Flutter app currently contains the first responsive, synthetic-data
demonstration slice for Bloom Maternity Care. It is a research prototype, not a
clinical service.

## Run locally

```powershell
cd apps\patient_app
flutter pub get
flutter run -d chrome
```

Run the app tests and static analysis with:

```powershell
flutter test
flutter analyze
```

## Demonstration flow

- Start at the responsive welcome screen and select a synthetic demo role.
- Continue to the demo; role selection is not sign-in or authorization.
- Switch between Mother, Frontline worker, and Clinical professional demo roles.
- Review the synthetic record `BLOOM-SYN-001`, inspect its source lines, and
  verify or flag extracted fields.
- See missing values explicitly; the prototype never fills them in.
- Ask Bloom AI a question and observe an abstention because no approved
  evidence collection or model is connected.
- Mark the sample review request as reviewed locally.
- Switch the prototype's navigation labels between English, Telugu, and Hindi.

Role switching is only a visual demonstration. It is not authentication or
authorization. Review actions and AI responses are simulated and are not sent
to a clinician. Only synthetic fixture data is used. Record content remains
English in this milestone; translated clinical content requires qualified
review.

No backend, database, live AI provider, hospital connection, emergency
dispatch, or real patient account is connected. Keep future provider
credentials out of Git and use synthetic data in tests and screenshots.
