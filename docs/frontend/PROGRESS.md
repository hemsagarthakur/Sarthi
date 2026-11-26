# Phase 3 frontend progress

> Authorship and AI assistance: see [AI_USAGE_LOG.md](AI_USAGE_LOG.md).
> Only verified work is marked Completed.

Branch `feature/frontend` · worktree `/Users/harshitthakur/Desktop/sarthi-frontend`.
The plan is in [PHASE_3_PLAN.md](PHASE_3_PLAN.md).

| Sub-phase | Description | Status |
|---|---|---|
| 3A | Frontend preparation and baseline verification | Completed (26/11/2026) |
| 3B | Shared UI components | In Progress — 3B.1 and 3B.2 components implemented and tested; basic device launch reported; full device checks pending |
| 3C | Onboarding and authentication interfaces | Pending |
| 3D | Traveller module | Pending |
| 3E | Caretaker module | Pending |
| 3F | Account linking and consent | Pending |
| 3G | Routes and journey navigation | Pending |
| 3H | Safety, settings and accessibility | Pending |
| 3I | Final frontend verification | Pending |

## Built screens

None yet. The only views are the temporary Phase 1C foundation and
navigation-check views, which are not Figma screens.

## 3A record (26/11/2026)

**Environment**
- Directory `/Users/harshitthakur/Desktop/sarthi-frontend`, branch
  `feature/frontend`, clean working tree at the start.
- Branch base `7781501`. `main` has one newer database-only commit (`ae6bd2c`);
  no app files differ.
- Flutter 3.47.0 (channel reported as `[user-branch]`).

**Baseline gate**
- `flutter pub get`: resolved. `pubspec.lock` SHA-1 is unchanged
  (`3c2a0668…`). 12 newer incompatible versions are reported, which is
  expected (decision D8).
- `flutter analyze`: no issues found.
- `flutter test`: all 26 tests passed.
- `dart format --set-exit-if-changed lib test tool`: 28 files, 0 changed.
- No app source, dependency, backend, database or shared documentation file
  was changed.

**Design review:** the local PDF/SVG exports were rendered to temporary images
outside the repository for read-only inspection. Asset inventory, frame-to-layout
map and conflicts C1–C12 are in [PHASE_3_PLAN.md](PHASE_3_PLAN.md#design-baseline-from-3a-review).

**Approval and final verification**
- The student approved the plan and decisions FD1–FD10, including reusable
  layouts (FD7), a separate mock-data directory (FD8), password-based
  authentication (FD9) and equivalent English/Nepali layouts (FD10).
- Final gate re-run: lockfile unchanged, format clean, analysis clean, all 26
  tests passed. App code, dependencies, backend, database and shared
  documentation are unchanged; no private exports or credentials are tracked.
- Recorded in the checkpoint commit
  `docs: establish Phase 3 frontend development plan and baseline`.

**Carried forward:** unresolved design conflicts and missing illustrations are
listed by sub-phase under
[Pending requirements](PHASE_3_PLAN.md#pending-requirements-by-sub-phase).
Illustration export is required before 3B.

## 3B preparation record (26/11/2026)

**Figma MCP verification:** read-only access to file `P28J8SqayXLxend6sMRFpS`
confirmed: 117 frames, 20 components, colour variables matching
`app_colors.dart`, typography and dimensions per layer. Nothing in Figma was
modified.

**Design findings:** body text is 24 px (C11 closed); headings 30 px; T01
supporting text 17–19 px; step labels are regular ink in Figma; the header is
specified in FD14. The "empty" panels (C9) contain white phone artwork.
Decisions FD11–FD15 approved; FD16 proposed.

**Assets tracked in the app:** place, bus, done (star) and help (warning) as
1×/2×/3× transparent PNGs in `app/assets/images/` (12 files). The existing
logo is unchanged.

**Held separately** in the Git-ignored `docs/frontend/pending-assets/` (not
bundled, not committed): home, centre, market and walk (provenance
unconfirmed), person and caregiver (licence unconfirmed), and phone (white
artwork; burgundy panel proposed in FD16).

**Verification:** every file passed PNG integrity checks, is RGBA with a
transparent background, and has the exact 140/280/420 px size. Each matched
Figma's own render of the 140 dp instance (mean difference ≤ 1.1 of 255). No
temporary Figma URL appears in the repository. `pubspec.yaml` and
`pubspec.lock` are unchanged. Analysis and tests are recorded in the AI usage
log entry for this session.

**Not started:** shared UI components and asset registration in `pubspec.yaml`.

## 3B.1 record (26/11/2026)

**Delivered:** [component guide](PHASE_3B1_COMPONENT_GUIDE.md) for the screen
layout, brand header and language switch, five button variants and the
Listen/HELP row, labelled field with password visibility, illustration
panel, step indicator and linked-person row. It covers Figma values
(route button `1:152` and linked-person row `76:2633` inspected read-only),
behaviour, localization keys, component tests and visual criteria V1–V9.

**Not delivered:** Dart code; the components are student-authored from the
guide.

**Checks:** branch `feature/frontend`, clean tree before the change; format
clean, analysis clean, all 26 tests passed, `pubspec.lock` unchanged. No app
file was modified.

**Decided (26/11/2026):** FD17 and FD18 approved; header wordmark "Sarthi";
debug-only component gallery approved (FD19).

## 3B.1 implementation record (26/11/2026)

**Housekeeping:** the accidentally deleted shared `docs/AI_USAGE_LOG.md` was
restored from Git (no content change).

**Components** (`app/lib/widgets/`): `SarthiScreenLayout`, `BrandHeader`
(language pill moves to its own line when it cannot fit, FD18),
`SarthiButton` (primary, secondary, route with detail line, listen, help; icon
on every button, FD17), `ListenHelpRow` (stacks when labels cannot fit),
`LabelledTextField` (Show/Hide password, error with icon),
`IllustrationPanel` (takes an `AppArtwork` value, never a path),
`StepIndicator` (locale digits, e.g. "चरण २ / ४"), `LinkedPersonRow`.
Support: `lib/constants/app_artwork.dart` (FD20), `lib/utils/text_measure.dart`,
new theme tokens (section gap, pill radius, wordmark, pill, step-label and
person-name styles).

**Gallery:** `lib/screens/common/component_gallery/` at `/debug/components`,
registered and linked from the start view only when `kDebugMode` is true
(FD19).

**Assets and strings:** place, bus, done and help registered in
`pubspec.yaml`. 38 new keys in both ARBs (component, artwork and gallery
strings); Nepali wording still needs a native-speaker check.

**Tests:** 40 new tests in `test/widgets/` with a shared helper
(`test/helpers/pump_sarthi.dart`). Component tests load the bundled Inter and
Noto fonts (`test/widgets/flutter_test_config.dart`) so the responsive checks
use real text widths. They cover colours, 68 dp heights, icons, taps,
semantics labels, both locales, 320 dp at 2× text, asset loading and the
Flutter tap-target, label and contrast guidelines. One existing test
(`localization_test.dart`) compared the ARB keys with a fixed list of
temporary-view keys; it now checks those keys are present and a new test
checks that English and Nepali have exactly the same non-empty keys.

**Gate:** `dart format` clean (50 files), `flutter analyze` no issues,
`flutter test` 67/67 passed, `flutter build apk --debug` succeeded,
`pubspec.lock` unchanged, no package added.

**Open:** remaining 3B plan components (picture card, list/menu row, code
display, confirmation layout); device milestone 1 (V1–V9 on the Realme phone, both languages,
largest font, TalkBack); Nepali string review; FD16 phone panel; licences for
the held artwork.

## 3B device report (26/11/2026, student-reported)

The student launched the debug component gallery on their physical Android
phone and reported that it appears to work correctly. This is recorded as a
basic launch check only. The detailed checks V1–V9, the largest system font,
TalkBack and the Nepali glyph review were not reported and are **not**
marked as passed.

## 3B.2 record (26/11/2026)

**Components** (`app/lib/widgets/`): `PictureCard` (white card, large picture,
label; one button named by its label, picture decorative), `PictureCardGrid`
(two equal cards per row as in Figma; one per row when a label's longest word
would not fit, so words are never split) and `RoleSelectionCards`
(Traveller/Caretaker for S02). Destination cards for D01 are `PictureCard`s
whose labels come from data, plus the fixed "New place" card.
`ArtworkImage` was extracted from `IllustrationPanel` so both draw artwork and
temporary icons the same way (FD20); the panel's behaviour is unchanged.

**Values:** 184 × 180 card from `docs/design/design-system.md`; radius 18,
1 dp line border, 12 dp padding and bold 24 label from existing tokens;
96 dp picture (new tokens `pictureCardMinHeight`, `pictureCardArtwork`).
Figma was not re-inspected; exact picture size and label colour are to be
compared with frames S02/D01 during the V1 device check.

**Gallery and strings:** role and destination sections added. 8 new keys in
both ARBs (role and New place labels, gallery samples).

**Tests:** 7 new (picture card, grid layout at 440 dp and at 320 dp/2× in both
languages, role cards) and one gallery test extended to tap a role card.

**Gate:** format clean (56 files), analysis clean, 74/74 tests passed, debug
APK built, `pubspec.yaml`/`pubspec.lock` unchanged, no package added.

## Remaining 3B acceptance items

1. Plan components not yet built: list/menu row, code display and
   confirmation layout (could instead move to 3E/3F, which first use them;
   student decision).
2. Device milestone 1: V1–V9, largest system font, TalkBack, Devanagari
   rendering, including the new picture cards.
3. Native-speaker check of the Nepali strings.
4. Source and licence of the Traveller and Caretaker artwork, and provenance
   of home, centre, market and walk (temporary icons until then).
5. FD16 burgundy panel for the phone artwork, if that artwork is used.

## Physical-device milestones

| After | Status |
|---|---|
| 3B | Partial — gallery launch reported by the student (26/11/2026); V1–V9, largest font and TalkBack not yet checked |
| 3C | Pending |
| 3E | Pending |
| 3G | Pending |
| 3I | Pending |

The four Phase 1C device checks deferred to Phase 1F remain open. They are
tracked in the root README and are not repeated here.
