# AI Usage Log

A record of every AI session on this project: which tool, what it was asked and what it produced.

| Date | Tool | What I asked | What it gave | How I used it |
|---|---|---|---|---|
| 25/11/2026 | Claude Code | Which files a Flutter project needs, incl. AI guideline files | Suggested folder structure and file list | Chose a simplified structure |
| 25/11/2026 | Claude Code | Set up the project | Ran `flutter create` in `app/`; wrote README files | Project scaffolding only, no app logic |
| 26/11/2026 | Claude Code | Project documentation | Wrote AGENTS.md, CLAUDE.md, app/README.md and the templates for figma.md, DECISIONS.md and this log | Guidelines and empty templates; I fill in the content |
| 26/11/2026 | Claude Code | Document the Figma design from my PDF/SVG export | Wrote docs/design/figma.md, design-system.md, user-flows.md, screens.md (colours, contrast checks, flows, 117-screen inventory) | Reference for building the app; to be checked against Figma |
| 26/11/2026 | Codex | Inventory the existing SARTHI project and report Phase 1 initialization status | Read-only analysis of Flutter scaffold, documentation, missing backend/database setup and absent Git repository | Used to scope Phase 1A; no files were changed in that session |
| 26/11/2026 | Codex | Implement Phase 1A documentation and project structure from the supplied brief | Added backend/database placeholders and root ignore rules; retained Android Gradle wrapper files for future Git tracking; revised project guidance, README, decisions and development plan; ran existing Flutter analysis and test | Development planning and repository organization only; no dependencies, app features, Git repository or database created; review against the academic brief |
| 26/11/2026 | Codex | Implement Phase 1B Git initialisation and baseline review | Reviewed source and academic references, excluded private originals and generated files, initialized local `main`, verified ignore rules and the existing Flutter analysis/test, and created a baseline commit | Local version history only; no remote, dependencies, backend, database or app logic changes |
| 26/11/2026 | Codex | Verify Phase 1C.1 Flutter and Android toolchain, baseline checks and device readiness | Split Phase 1C in README and development plan; inspected Flutter/Dart, doctor, ADB, Java and Gradle; passed analysis, widget test and offline debug APK build; ignored generated Kotlin cache | Automated checkpoint passed. Physical-device verification deferred to 1C.8; warnings: unknown Flutter channel, unaccepted Android licences, duplicate ADB binaries and Java native-access notice. No app source, SDK versions or dependencies changed. |
