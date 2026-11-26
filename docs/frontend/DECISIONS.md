# Phase 3 frontend decisions

> **Attribution:** AI-drafted record (Claude Code, Phase 3A), reviewed and
> approved by the student on 26/11/2026.

Frontend-specific decisions for `feature/frontend`. Project-wide decisions
D1–D22 stay in [`docs/DECISIONS.md`](../DECISIONS.md) and are read-only on
this branch. Numbering uses an `FD` prefix to avoid clashes.

### FD1 — Use "Caretaker" consistently in code
Status: Approved by student (26/11/2026)
Decision: Code identifiers, files and route names use `Caretaker`. Approved
Figma UI wording is kept as designed, and inconsistencies are reported (plan
conflict C1) rather than changed without approval.
Reason: One term in code avoids confusion; changing user-facing wording is a
design decision.

### FD2 — Follow the AGENTS.md screen folder structure
Status: Approved by student (26/11/2026)
Decision: Screens go in `lib/screens/{onboarding,authentication,traveller,caretaker,common}/<screen>/`.
The folder hints in `docs/design/screens.md` (`auth/`, `home/`, `journey/`…)
are not used.
Reason: AGENTS.md is the governing project rule set.

### FD3 — Record frontend progress only in app/README.md and docs/frontend/
Status: Approved by student (26/11/2026)
Decision: Phase 3 status, decisions and AI use are recorded here and in
`app/README.md`. The root README, `docs/design/screens.md` and the shared
decision and AI logs are not edited on this branch.
Reason: Shared documents are owned by the `main` workstream; this avoids
merge conflicts. The student reconciles shared records when branches merge.

### FD4 — Original artwork only; design exports read-only
Status: Approved by student (26/11/2026)
Decision: The Figma PDF/SVG and design docs are reference only. Illustrations
come from manual exports of the original Figma artwork. No replacement or
placeholder illustrations are added without approval.
Reason: Preserves the Assignment 1 visual identity and avoids unlicensed or
invented artwork.

### FD5 — Preserve the existing foundation and dependencies
Status: Approved by student (26/11/2026)
Decision: Reuse the existing theme, GoRouter, Provider state, localization and
service abstractions. No package is added or upgraded without approval.
Reason: The foundation is verified (26 tests, device check) and decision D8
locks Android implementation packages.

### FD6 — Phase 3 breakdown and device milestones
Status: Approved by student (26/11/2026)
Decision: Sub-phases 3A–3I as listed in [PHASE_3_PLAN.md](PHASE_3_PLAN.md),
with major physical-device checks after 3B, 3C, 3E, 3G and 3I.
Reason: Small, separately verified checkpoints with regular real-phone checks.

### FD7 — Build about 11 reusable layouts instead of 117 screens
Status: Approved by student as a planning decision (26/11/2026)
Decision: Implement the layouts listed in the plan's frame-to-layout map.
Journeys (J/O/R/NP) use one data-driven step screen, and X01–X10 use one
parameterised edit/remove flow. Nepali uses the same screens with `app_ne.arb`.
Reason: Matches `screens.md` guidance and reduces duplicated code.

### FD8 — Isolate mock data in a separate directory behind service interfaces
Status: Approved by student as a planning decision (26/11/2026)
Decision: Screens depend on service interfaces in `lib/services/`. Mock
implementations and sample data (prototype names, places and routes, labelled
as sample data) are kept in a separate mock-data directory, never mixed into
production services. The exact path is recorded when it is first created.
Real API implementations replace them in Phases 4+ without screen changes.
Reason: Keeps sample data out of production paths and avoids inventing API
contracts before Phase 2 defines them.

### FD9 — Password-based authentication
Status: Approved by student (26/11/2026)
Decision: Traveller and Caretaker sign-in uses email or mobile plus password
(T01/C01 layout). Phase 3C builds the interface against a mock service; real
JWT/bcrypt authentication arrives in Phase 4. Whether the T02 password-entry
demo and the fixed demo code in T07/T08 appear in the app is decided in 3C.
Reason: Matches the finalised stack and the planning specification, which says
the separate password-entry demo must not be on the normal login path.

### FD10 — Equivalent English and Nepali layouts
Status: Approved by student (26/11/2026)
Decision: Nepali uses the same screens, widgets and actions as English, with
text from `app_ne.arb`. The NP01–NP07 frames are a translation reference, not
separate layouts. Their differences (text list on NP01, "सहयोग" second buttons)
are recorded as pending wording checks for 3G.
Reason: Gives Nepali users the same features and keeps one code path per screen.
