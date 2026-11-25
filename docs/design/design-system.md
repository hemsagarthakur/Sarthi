# Sarthi Design System

Taken from the Figma export. Values are in Figma px on a 440 px wide frame; in
Flutter use the same numbers as logical pixels (dp) and check them on the real phone.

## 1. Colours

| Token | Hex | Used for |
|---|---|---|
| `background` | `#F7E4DB` | Screen background (peach) |
| `primary` | `#E59D46` | Main action button (gold) — dark text on top |
| `brand` | `#671313` | HELP button, headings, app name, secondary button text (burgundy) |
| `listenBg` | `#E2F3E9` | Listen button background (mint) |
| `listenText` | `#225338` | Listen button text, success accents (dark green) |
| `info` | `#3B6E8C` | Language switch (EN / नेपाली), bus illustration, info buttons (blue) |
| `surface` | `#FFFFFF` | Secondary buttons, input fields, picture cards, illustration panels |
| `logoTile` | `#DAD0C7` | Logo tile background |
| `textPrimary` | `#25282A` | Body text |
| `accentGold` | `#DBB471` | Illustration accents |
| `accentBlueLight` | `#D6EEF0` | Illustration accents |

### Contrast checks (WCAG 2.1)

| Pair | Ratio | Result |
|---|---|---|
| `textPrimary` on `background` | 12.1 : 1 | AAA |
| `brand` on `background` | 10.2 : 1 | AAA |
| `textPrimary` on `primary` (gold button) | 6.5 : 1 | AA |
| `brand` on `primary` | 5.5 : 1 | AA |
| White on `brand` (HELP) | 12.5 : 1 | AAA |
| `listenText` on `listenBg` (Listen) | 7.7 : 1 | AAA |
| White on `info` (language switch) | 5.5 : 1 | AA |
| `brand` on `surface` (secondary buttons) | 12.5 : 1 | AAA |
| ⚠ White on `primary` | 2.3 : 1 | **Fail** — never put white text on gold |

## 2. Typography

| Style | Size | Weight | Colour | Used for |
|---|---|---|---|---|
| Heading | 30–36 px | Bold | `brand` | Screen title ("Who are you?", "Walk to the bus stop") |
| Body | 24 px | Regular | `textPrimary` | Instructions, explanations |
| Step label | small caps | Bold | `brand` | "STEP 1 OF 4" |
| Button | 20–24 px | Bold | depends on button | All buttons |
| Field label | small | Bold | `brand` | "Email or mobile number" |

- Font: clean sans-serif (the export has text converted to outlines; Inter or the
  phone's system font are close matches). Pick a font that also supports
  Devanagari for Nepali, e.g. *Noto Sans* + *Noto Sans Devanagari*, or *Mukta*.
- Respect the phone's text-size setting; the Settings screen has a "Large text" option.

## 3. Layout and spacing

| Item | Value |
|---|---|
| Frame | 440 × 1000 px, corner radius 28 |
| Side padding | 28 px (content width 384 px) |
| Order on every screen | Header → Listen / HELP row → Title → Content → Buttons at the bottom |
| Buttons | Stacked at the bottom, full width, main action first |
| Choices per screen | 2–3 actions (max ~5 list items on dashboards) |

## 4. Components

| Component | Size | Description |
|---|---|---|
| **App header** | full width | Logo tile (52 × 52, `logoTile`) + "Sarthi" in `brand` + language pill "EN / नेपाली" (`info`, white text) on the right |
| **Listen button** | 158 × 56 | `listenBg` with `listenText` label; reads the current screen aloud |
| **HELP button** | 158 × 56 | `brand` background, white bold "HELP"; opens the help flow |
| **Primary button** | 384 × 68 | `primary` gold, dark bold text, rounded — the main action |
| **Secondary button** | 384 × 56 | `surface` white, `brand` bold text — alternatives, Back, Cancel |
| **Picture card** | 184 × 180 | White card with large icon and label (role choice, destinations) |
| **Illustration panel** | 384 × 148–359 | White rounded panel with one large illustration (bus, walker, star, warning) |
| **Text field** | 384 × ~48 | White, rounded, grey border, bold `brand` label above |
| **Step label** | — | "STEP n OF 4" above the instruction on journey screens |
| **List row** | 384 wide | Saved place / trip / journey-progress rows ("Home · Kalanki") |
| **Code display** | — | Large short code, e.g. "SAR-4827", with expiry note |

## 5. Icons and illustrations

Reused from Assignment 1 (flat, warm colours):

| Illustration | Meaning |
|---|---|
| Sarthi logo (route line with two pins) | App brand |
| House | Home |
| Building | Work / Centre |
| Market stall | Market |
| Map pin with heart | New / saved place |
| Walking person | Walking step |
| Blue microbus | Bus step |
| Gold star | Arrived / success |
| Warning triangle | Problem (late bus, wrong password, missed stop) |
| Person with heart | Traveller / account |
| Adult with child | Caretaker |

Export these from Figma as SVG (or PNG 3x) into `app/assets/icons/` and
`app/assets/images/`. Give every icon a screen-reader label.

## 6. Interaction rules

1. Listen and HELP on every screen.
2. Back always goes to the previous screen.
3. No timers or automatic moves — the user taps to continue.
4. One instruction per journey step, with a picture.
5. Confirm before anything that cannot be undone ("End this trip?", "Remove home?", "Sign out?").
6. Problems always offer a safe action first ("Stay at the bus stop", "Stay in a safe place") and a way to reach the caregiver.
7. Sharing the journey needs the traveller's approval and can be turned off.

## 7. Mapping to Flutter

| Design | Flutter |
|---|---|
| Colour tokens | `app/lib/theme/app_colors.dart` |
| Text styles | `ThemeData.textTheme` in `app/lib/theme/` |
| Primary / secondary buttons | `FilledButton` / `OutlinedButton` themes with `minimumSize` 68 / 56 |
| Header + Listen/HELP | One shared scaffold widget used by every screen |
| Picture card, step label, list row | Widgets in `app/lib/widgets/` |
| English / Nepali text | `app/lib/l10n/app_en.arb`, `app_ne.arb` |
