# Phase 3B.1 — Shared UI component guide

> **Attribution:** AI-drafted implementation guidance (Claude Code, 26/11/2026)
> from read-only Figma inspection and the existing Flutter foundation. Under
> the assignment brief, the Dart code for these components must be written by
> the student unless the lecturer explicitly authorizes AI-generated code.
> This guide gives specifications, structure, test cases and acceptance
> criteria only. It contains no implementation code.

Scope: the shared building blocks every Phase 3 screen will use. No screen,
real audio, calling, authentication or backend behaviour is part of 3B.1.

## 1. Ground rules for every component

| Rule | Source |
|---|---|
| Use existing tokens only: `AppColors`, `AppTypography`, `AppSpacing`, `AppRadii`, `AppTheme`. Add a token to `lib/theme/` only when Figma has a value the theme lacks, and record it. | FD5, FD14 |
| No hard-coded strings. Every visible text and semantics label comes from `AppLocalizations`, with the key in both `app_en.arb` and `app_ne.arb`. | AGENTS.md §7 |
| Same layout for English and Nepali; only text changes. Test both locales. | FD10 |
| No fixed widths. Fill the available width; never use the Figma 384/184/158 px widths as hard constraints. Heights are minimums, not fixed values, so text at 2× scale can grow. | Scope requirement |
| Tap targets: main buttons at least 68 dp, secondary controls at least 56 dp, nothing below 48 dp. | AGENTS.md §7 |
| Every action has an icon plus text, and a semantics label. | AGENTS.md §7, FD17 (proposed) |
| Never white text on gold. | AGENTS.md §7 |
| Only approved artwork from `app/assets/images/`; nothing from `pending-assets/`. | FD15 |
| Keep widgets small and stateless where possible; behaviour is passed in as callbacks. | AGENTS.md §8 |

Suggested files (one widget per file, `snake_case.dart`):

```text
app/lib/widgets/
├── sarthi_screen_layout.dart   # 3.1 reusable screen layout
├── brand_header.dart           # 3.2 logo, wordmark, language switch
├── sarthi_button.dart          # 3.3 primary/secondary/route/listen/help variants
├── listen_help_row.dart        # 3.3 Listen + HELP pair
├── labelled_text_field.dart    # 3.4 field with label, optional password toggle
├── illustration_panel.dart     # 3.5 panel that accepts approved artwork only
├── step_indicator.dart         # 3.6 STEP n OF m label
└── linked_person_row.dart      # 3.7 linked person card
app/lib/constants/app_artwork.dart   # approved artwork list (extends AppAssets)
app/test/widgets/<widget>_test.dart  # one test file per widget
app/test/helpers/                    # shared pump helper (theme + l10n + Provider)
```

## 2. Verified Figma values

| Element | Figma value (node) | App value |
|---|---|---|
| Screen padding | 28 horizontal, 24 vertical; 20 gap between sections | `AppSpacing.screenHorizontal`, `large`; 20 gap (new token or `large`) |
| Logo tile | 52 × 52 (`1:41` instance) | Existing `AppAssets.logo` |
| Wordmark "Sarthi" | Inter Bold 26, burgundy | New style or `heading.copyWith(fontSize: 26)`; brand wordmark stays "Sarthi" in both languages |
| Language pill | 158 × 56, radius 28, blue `#3B6E8C`, Noto Sans Devanagari Bold 20, white, "EN / नेपाली" | Min height 56, width from content |
| Listen / HELP | Two buttons in one row, 16 gap, each 68 high; mint/green and burgundy/white, Inter Bold 24 | `SarthiButton` listen/help variants |
| Primary button | Gold `#E59D46`, ink text, Bold 24, 68 high, radius 18 (`1:144`) | Existing `FilledButton` theme |
| Secondary button | White, burgundy text, Bold 24, 68 high (`1:146`) | Existing `OutlinedButton` theme |
| Route button | Blue `#3B6E8C`, white text, Bold 24, 68 high (`1:152`); route detail text below in 22 regular | New variant; detail text uses body style (FD12) |
| Field | Label Bold 18 burgundy; surface 58 high, radius 18, 1 px line border, 18 px side padding, value 20 (`75:2641`) | Existing input theme (FD12) |
| Illustration panel | White, radius 18, 190 high, artwork 140 × 140 centred (`Picture / …`) | Min height 190, artwork 140 dp |
| Step label | Figma: regular ink 24 inside the instruction text | FD13: separate bold burgundy label |
| Linked-person row | White, 1 px line border, radius 18, 18/12 padding, name Bold 22 burgundy, status Regular 17 (`76:2633`) | Name in a bold burgundy style of at least 22; status at least 20 (FD12) |
| Heading | Bold 30 | Existing 34 (FD11) |

Colour pairs all come from the checked contrast table in
`docs/design/design-system.md`. White on blue is 5.5 : 1 (AA).

## 3. Component specifications

### 3.1 Reusable screen layout — `SarthiScreenLayout`

**Purpose:** one scaffold for every screen, in the Figma order: header →
Listen/HELP row → title → content → actions at the bottom.

**Inputs:** title text; content widget; list of action widgets (main action
first); `showListenHelp` (default true; required on traveller screens);
`onListen`, `onHelp` callbacks; optional header variant (FD14 language pill;
profile-icon variant for D01/C06 is decided in 3F, conflict C3).

**Behaviour:**
- `Scaffold` with peach background and `SafeArea`.
- The whole page scrolls as one unit, so header, title, content and actions
  stay reachable at large text sizes. When the content is short, actions sit
  at the bottom (a flexible gap fills the space, like Figma's "Flexible
  space"). When it is long, actions follow the content with no overlap. A
  `LayoutBuilder` plus `ConstrainedBox(minHeight: viewport)` around a column
  with a flexible spacer is one standard way to get both behaviours.
- Actions are full width, stacked, 12 dp apart.
- Title is a semantics header.
- No timers, no automatic navigation. System Back is left to GoRouter.

### 3.2 Brand header — `BrandHeader`

**Inputs:** none required; reads `AppState` through Provider for the current
language.

**Behaviour:**
- Logo (52 dp, existing semantics label `logoSemantics`), the "Sarthi"
  wordmark, and the language pill at the end.
- Tapping the pill switches between English and Nepali through the existing
  `AppState.setLanguagePreference`. No new state or persistence logic.
- If `languageSaveFailed` is true, show the existing localized
  `languageSaveFailed` message (live region) rather than failing silently.
- Narrow screens and large text: the pill must not overflow. Let the
  wordmark shrink or wrap first. If the pill still does not fit, move it to
  its own line under the logo (for example with `Wrap` or a
  `LayoutBuilder` breakpoint). Never clip the pill text.
- Semantics: the pill is a button labelled "Change language" with the
  current language as its value; visible text stays "EN / नेपाली".
- Icon rule: the pill may add a language icon if it still fits at 320 dp
  (decide visually; record the result).

### 3.3 Buttons — `SarthiButton` and `ListenHelpRow`

**Variants:** `primary` (gold, ink text), `secondary` (white, burgundy text),
`route` (blue, white text), `listen` (mint, green text), `help` (burgundy,
white text).

**Inputs:** label, icon, `onPressed`, variant.

**Behaviour:**
- Full width by default; minimum height 68 dp. The label wraps onto more
  lines at large text rather than truncating.
- Reuse the existing `FilledButton`/`OutlinedButton` themes for primary and
  secondary. Add the other three as styles built from existing colours, in
  one place, not per screen.
- Icon before the label (FD17, proposed: Figma buttons are text-only, but
  AGENTS.md requires an icon with every action). Suggested Material icons:
  listen `volume_up`, help `support_agent` or `sos`, route `directions_bus`,
  back `arrow_back`. Icons are decorative when the label is visible, so the
  button's semantics label is the text.
- `ListenHelpRow`: Listen and HELP side by side, equal width (`Expanded`),
  16 dp gap. When the two labels cannot fit side by side (narrow screen,
  large text or long Nepali text), stack them vertically instead of
  shrinking the text. HELP is never hidden.
- Listen and HELP only call their callbacks; no audio or calling in 3B.1.

### 3.4 Input field — `LabelledTextField`

**Inputs:** label, hint, controller, keyboard type, `isPassword`, optional
error text, autofill hints, text input action.

**Behaviour:**
- Visible label above the field (not only a placeholder), as in Figma.
- Uses the existing input theme: minimum 58 dp high, 18 dp radius, line
  border, burgundy focus border.
- Password mode: text is obscured by default. A "Show password" control with
  an eye icon toggles to "Hide password" with an eye-off icon. Figma places
  "Show password" below the field; keep that position with a tap target of
  at least 48 dp. State is local to the widget.
- Error text is friendly, below the field, and announced to screen readers;
  it is not shown in red only (add an icon).
- No validation rules or authentication logic in 3B.1.

### 3.5 Illustration container — `IllustrationPanel`

**Inputs:** an approved artwork value (not a free path), semantics label or
`decorative: true`, optional dark background (for FD16 only after it is
approved).

**Behaviour:**
- White surface, radius 18, full width, minimum height 190, artwork 140 dp
  centred (scales down only if the screen is narrower than the artwork).
- Accepts only the approved list: `place`, `bus`, `done`, `help`. The type
  must make it impossible to pass a pending asset path.
- Register the approved PNGs in `pubspec.yaml` (1× files only; Flutter finds
  the `2.0x/` and `3.0x/` variants). This is an asset registration, not a
  dependency change.
- Every artwork has a semantics label unless the screen text already says
  the same thing, in which case it is decorative.

### 3.6 Journey step indicator — `StepIndicator`

**Inputs:** current step, total steps.

**Behaviour:**
- Shows "STEP 1 OF 4" in bold burgundy (FD13), as its own line above the
  instruction.
- Localized with ICU placeholders, not string concatenation. Figma's Nepali
  frames use "चरण १ / ४" with Devanagari digits; format the numbers with the
  locale (for example `intl` `NumberFormat` for `ne`).
- Semantics: "Step 1 of 4", announced once, not as separate numbers.
- Rejects invalid input (current below 1 or above total) with an assertion.
- No progress bar or timer (not in the design).

### 3.7 Linked-person row — `LinkedPersonRow`

**Inputs:** name, status text, optional `onTap`.

**Behaviour:**
- White card, 1 px line border, radius 18, 18/12 padding, minimum height 88,
  grows with text.
- Name bold burgundy; status in the regular readable style (FD12).
- If `onTap` is given: whole row is one button with a trailing chevron icon,
  at least 48 dp high, semantics "name, status, button". Otherwise it is
  plain information.
- Names come from data; no sample names are built in.

## 4. Localization keys needed

Nepali text below is a proposal taken from the Figma NP frames where
available; it must be checked by the student or a native speaker (C4).

| Key | English | Nepali (verify) |
|---|---|---|
| `listenAction` | Listen | सुन्नुहोस् (Figma NP) |
| `helpAction` | HELP | सहयोग (Figma NP) |
| `languageSwitchLabel` | EN / नेपाली | EN / नेपाली |
| `languageSwitchSemantics` | Change language | भाषा बदल्नुहोस् |
| `showPassword` | Show password | पासवर्ड देखाउनुहोस् |
| `hidePassword` | Hide password | पासवर्ड लुकाउनुहोस् |
| `stepIndicator` | STEP {current} OF {total} | चरण {current} / {total} (Figma NP) |
| `stepIndicatorSemantics` | Step {current} of {total} | चरण {current}, जम्मा {total} |
| Artwork labels | Map pin, Blue microbus, Gold star, Warning sign | to be written |

Existing keys `logoSemantics`, `sarthiBrand` and `languageSaveFailed` are
reused. Note: the existing `sarthiBrand` is "SARTHI"; Figma's header shows
"Sarthi". Use a new key or confirm which casing the header uses.

## 5. Component tests to write

Use a shared helper that pumps a widget inside `MaterialApp` with
`AppTheme.light`, both localization delegates and a Provider `AppState` with
an in-memory `PreferencesService` (as the existing tests do).

| Widget | Test cases |
|---|---|
| All | Renders in `en` and `ne`; no overflow at 320 × 640 dp with 2.0 text scale; every tappable control is at least 48 dp; `meetsGuideline(androidTapTargetGuideline)`, `labeledTapTargetGuideline` and `textContrastGuideline` pass |
| `SarthiScreenLayout` | Order header → Listen/HELP → title → content → actions; title is a header in semantics; actions reachable by scrolling when content is long; actions at bottom when content is short; Listen/HELP hidden only when `showListenHelp` is false |
| `BrandHeader` | Logo has semantics label; tapping the pill calls `setLanguagePreference` with the other language and the UI switches; save failure shows the localized message; pill stays fully visible at 320 dp/2× |
| `SarthiButton` | Each variant uses the expected background and text colour; primary never has white text; minimum height 68; icon present; `onPressed` called once per tap; label wraps instead of overflowing |
| `ListenHelpRow` | Both present; equal width when side by side; stacks without overflow at 320 dp/2× and in Nepali; callbacks fire |
| `LabelledTextField` | Label visible; password obscured by default; toggle shows then hides text and changes its label and icon; toggle target at least 48 dp; error text shown with icon and announced |
| `IllustrationPanel` | Each approved artwork loads (`precacheImage` or golden-free image check); 140 dp artwork in a panel at least 190 dp high; semantics label present or excluded when decorative; the artwork type has no value for pending assets |
| `StepIndicator` | English "STEP 1 OF 4"; Nepali uses Devanagari digits; semantics "Step 1 of 4"; bold burgundy style; assertion for invalid steps |
| `LinkedPersonRow` | Name and status shown; tappable variant has a chevron, button semantics and fires `onTap`; non-tappable variant has no button semantics; grows at 2× text |

The existing 26 tests must keep passing unchanged.

## 6. Visual acceptance criteria

Checked on the emulator during development and on the Realme phone at the
3B device milestone.

| # | Criterion |
|---|---|
| V1 | Colours, radii and spacing match the Figma frames side by side (`1:333`, `1:256`, `1:873`, `1:799`, `76:2636`). |
| V2 | Header reads logo → "Sarthi" → language pill; the pill is never clipped. |
| V3 | Listen (mint) and HELP (burgundy) look like the Figma row; HELP is always visible. |
| V4 | Gold buttons have dark text; route buttons are blue with white text. |
| V5 | Artwork is sharp (no blur) on the phone and has no visible box behind it. |
| V6 | Nepali text renders fully (no missing glyphs) and fits the same layouts. |
| V7 | At the phone's largest system font, nothing overlaps or is cut off; the page scrolls. |
| V8 | TalkBack reads each control once, with a sensible label, in a logical order. |
| V9 | Calm presentation: no flashing, no animations beyond the platform defaults. |

## 7. Manual verification needed

- A temporary debug-only component gallery (route or separate entry point,
  removed before 3I) is useful for the device check; it needs student
  approval as it is a temporary route.
- 3B device milestone: V1–V9 on the Realme RMX3471, in both languages, at
  default and largest font size, with TalkBack on for V8.
- Native-speaker check of the new Nepali strings.
- FD16 (burgundy phone panel) visual decision, if the phone artwork is used.

## 8. Open questions for the student

1. **FD17 (proposed):** add a Material icon to every button, although Figma
   buttons are text-only. AGENTS.md requires it.
2. **FD18 (proposed):** header pill moves to its own line when it cannot fit
   beside the wordmark.
3. Wordmark casing: "Sarthi" (Figma header) or "SARTHI" (existing key).
4. Whether to add a debug-only component gallery for the device check.
5. Lecturer authorization status for AI-generated code.
