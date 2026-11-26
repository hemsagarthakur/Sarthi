# Phase 3 frontend AI usage log

Record of AI sessions on `feature/frontend`. Earlier sessions are in the shared
[`docs/AI_USAGE_LOG.md`](../AI_USAGE_LOG.md).

The assignment brief states that generative AI tools may only support
brainstorming and idea generation, and that all written content, coding and
final outputs must be the student's own work. Implementation assistance and
AI-drafted assessed documentation require explicit authorization.

| Date | Tool | What I asked | What it gave | How I used it |
|---|---|---|---|---|
| 26/11/2026 | Claude Code | Inspect the project and report readiness for Phase 3 (read-only) | Summary of architecture, implementation status, Figma references, missing assets and blockers | Used to scope Phase 3A; no files changed |
| 26/11/2026 | Claude Code | Phase 3A: verify baseline, review Figma exports, draft frontend planning documents | Ran `pub get`, analyze, 26 tests and format check (all passed, lockfile unchanged); rendered exports to temporary images for review; drafted PHASE_3_PLAN, PROGRESS, DECISIONS, this log and an app README section | Draft for student review and editing before commit; no app code or dependencies changed |
| 26/11/2026 | Claude Code | Finalize Phase 3A with the student's approved decisions | Recorded FD7–FD10 as approved, listed open conflicts and missing illustrations by sub-phase, re-ran the verification gate (26 tests passed, analysis clean, lockfile unchanged) and created the 3A checkpoint commit | Documents keep their AI-drafted attribution and were approved by the student; no app code or dependencies changed |
| 26/11/2026 | Claude Code (Figma MCP, read-only) | Verify the Figma MCP connection; then prepare 3B by retrieving the original illustrations | Confirmed read access to frames, components, variables and typography (C11 closed: body 24 px). Exported 11 artwork components as SVG, removed only the export's canvas background, rasterised transparent 1×/2×/3× PNGs locally and checked them against Figma's renders. Placed 8 approved assets in `app/assets/images/` and held 3 in `docs/frontend/pending-assets/`. Drafted FD11–FD15 and updated the plan and progress | Figma file not modified; no app code, package or lockfile change; asset method and wording need student review |
| 26/11/2026 | Claude Code | Finalize 3B preparation: commit planning updates and confirmed assets only | Moved home, centre, market and walk to the Git-ignored pending folder (provenance unconfirmed); recorded FD15 approval and proposed FD16 (burgundy panel for white phone artwork); verified analysis, tests, lockfile and file ownership; created the checkpoint commit | Only place, bus, done and help artwork committed; no UI code or packages; 3B remains In Progress |
| 26/11/2026 | Claude Code (Figma MCP, read-only) | Phase 3B.1 shared UI components | Inspected the route button and linked-person row; wrote a component guide (specifications, localization keys, component tests, visual criteria) and proposed FD17–FD18. No Dart code, because no lecturer authorization for AI-generated code is recorded | Guidance for student-authored coding; student to review the guide and write the components |
