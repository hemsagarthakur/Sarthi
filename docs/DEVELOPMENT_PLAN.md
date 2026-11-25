# Development plan

The root [README](../README.md) is the source of truth for phase status and
short completion summaries. Mark a phase Completed only after its work has
been verified. Follow [AGENTS.md](../AGENTS.md) for accessibility, security,
testing and academic integrity requirements. The Figma prototype is a design
reference, not evidence that a feature works.

| Phase | Scope | Completion evidence |
|---|---|---|
| 1A — Documentation and project structure | Keep the Flutter scaffold; reserve backend and database directories; align docs and ignore rules. | Structure and links inspected; historical decisions retained; no later-phase initialization. |
| 1B — Git initialisation | Initialize the repository, review ignore behavior and stage a clean baseline. | Git status shows only intended source/docs, with generated and credential files excluded; baseline commit recorded. |
| 1C — Flutter initialisation | Add app folders, assets, localization, theme, routing and state foundations; replace demo entry/test. | Flutter analysis and tests pass; Android/iOS scaffold still builds. |
| 1D — Backend initialisation | Create Express project, scripts, environment template, health endpoint and test foundation. | Server starts with documented configuration; health and test commands pass. |
| 1E — MySQL initialisation | Add schema migrations, seeds and connection configuration without real credentials. | Migrations and seed data run against a development database and can be repeated safely. |
| 1F — Integration and verification | Connect frontend, API and development database with explicit local configuration. | End-to-end smoke path and each layer's checks pass on supported development setup. |
| 2 — Database and backend foundation | Define core accounts, places, routes, trips, alerts and API contracts. | Migrations and API tests cover validation, errors and access control. |
| 3 — Flutter UI foundation | Build shared accessible components and app flows from the design system. | Screens match documented IDs; semantics, contrast, scaling and widget tests reviewed. |
| 4 — Authentication and registration | Implement traveller/caretaker sign-up and sign-in using JWT and bcrypt. | Auth tests cover success, failure, token handling and role authorization. |
| 5 — Profiles and account linking | Implement profiles and consent-based linking. | Traveller approval and revocation are enforced and tested. |
| 6 — Destinations and route management | Manage familiar places and easy/fast route choices. | Verified route data provenance, route choice and place permissions tested. |
| 7 — Step-by-step journey navigation | Present one instruction per screen, audio, progress and completion. | Real-device journey walkthrough and accessibility checks pass. |
| 8 — GPS and real-time caretaker monitoring | Add location permissions, map views and Socket.IO progress updates. | Consent, connection loss and location update paths tested on a real device. |
| 9 — Safety and emergency assistance | Add help contact, alerts and safe fallback flows. | Help actions, confirmation and failure states tested without misleading success messages. |
| 10 — Accessibility and offline functionality | Polish English/Nepali, text scaling, semantics, audio and SQLite fallback. | Accessibility review and offline/reconnect scenarios pass on a real device. |
| 11 — Integration and comprehensive testing | Run frontend, backend, database and end-to-end checks together. | Automated checks pass and observed defects are resolved or documented. |
| 12 — Deployment and APK generation | Deploy API and compatible MySQL hosting; produce Android APK. | Deployment health and signed/tested APK documented, with secrets kept out of Git. |
| 13 — User evaluation and documentation | Evaluate with 5–10 real participants and complete academic report. | Real consented feedback and findings recorded; no invented participant data. |

Plan phases in sequence, adjusting details through recorded decisions when
evidence warrants it. Prototype sample routes and account details must not be
treated as production data or credentials.
