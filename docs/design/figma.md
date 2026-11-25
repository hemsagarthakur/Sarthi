# Sarthi Design — Overview

Design documentation for **Sarthi – Your Travel Guide**, based on the Figma file
*Sarthi — Assignment 1 Complete Prototype* (exported 26/11/2026).

| | |
|---|---|
| Figma link | https://www.figma.com/design/P28J8SqayXLxend6sMRFpS/Sarthi-%E2%80%94-Assignment-1-Complete-Prototype?node-id=0-1 |
| PDF export | [`Sarthi — Assignment 1 Complete Prototype.pdf`](Sarthi%20—%20Assignment%201%20Complete%20Prototype.pdf) |
| SVG export | [`Sarthi — Assignment 1 Complete Prototype.svg`](Sarthi%20—%20Assignment%201%20Complete%20Prototype.svg) |
| Canvas | 6940 × 23020 px, one page, screens laid out in a grid |
| Screen frame | 440 × 1000 px (mobile portrait) |
| Screens | 117 frames (109 main-flow + 8 profile / linking) |

## Design documents

| File | Contents |
|---|---|
| [design-system.md](design-system.md) | Colours, typography, spacing, components, icons, accessibility checks |
| [user-flows.md](user-flows.md) | Flow diagrams for traveller, caregiver, safety and linking journeys |
| [screens.md](screens.md) | Full screen inventory with IDs, titles, actions and build status |
| `screens/` | Optional PNG exports of single frames for quick reference |

## Design summary

Sarthi is designed for people with intellectual and developmental disabilities.
The prototype rebuilds the Assignment 1 design and keeps its original logo,
illustrations and peach / burgundy / gold / green / blue palette.

**Design principles stated in the prototype**

- Large text and controls: main text 24 px, headings 30–36 px, buttons 56–68 px high,
  picture cards 184 × 180 px.
- Dark text on gold buttons for readability.
- **Listen** and **HELP** are available on every screen.
- **Back** always returns to the previous screen.
- **No timed steps** — the user moves on only by tapping.
- Short instructions, clear pictures, one instruction per step.

**Prototype scope** — simulated in Figma, real work in the app:

| Simulated in prototype | Needed in the app |
|---|---|
| Calls and SMS ("Demo call. No real call is made.") | Real phone call / SMS intent |
| GPS and bus times | Implement GPS in a later phase; verify transport data before presenting it as live |
| Accounts (sample details, code 2468, link code SAR-4827) | Backend accounts, authentication and approved account linking |
| Voice ("No audio plays in this Figma demo") | Text-to-speech for Listen |
| Nepali only for the Centre journey | Nepali for all screens |

This table compares the historical prototype with the final implementation plan.
The sample codes, identities and times are illustration data, not production
credentials or verified transport information. The current architecture and
phase boundaries are recorded in [`../DEVELOPMENT_PLAN.md`](../DEVELOPMENT_PLAN.md).

**Notes from the designer (in the Figma file)**

- Validate pictures, language and tasks with intended users and caregivers before
  implementation.
- Route details are illustrative. Use real landmark photos, recorded guidance and
  verified local travel data in the app.

## Sample data used in the prototype

| Item | Value |
|---|---|
| Traveller | Anish, phone 98••••1234 |
| Caregivers | Mum (98••••5678, mum@example.com), Aunt |
| Second traveller | Maya (linked to Mum) |
| Link code | SAR-4827 (expires in 10 minutes) |
| Verification code | 2468 |
| Saved places | Home · Kalanki, Centre · Ratnapark, Market · Asan, Library · Bhrikutimandap |
| Main journey | Kalanki → Ratnapark (Centre), 8:05–8:40 |
| Route options | Easiest 35 min (1 bus, 5 min walk) · Fastest 28 min (2 buses, change at Tripureshwor) · Less walking 40 min (1 bus, 2 min walk) |

## Changes from the Assignment 1 prototype

The brief allows building on earlier work only with clear development or improvement.
Record each change made while building the app (reasons go in `../DECISIONS.md`).

| Screen ID | What changed | Why |
|---|---|---|
| | | |
