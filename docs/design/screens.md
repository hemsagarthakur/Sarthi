# Sarthi Screen Inventory

All 117 frames from the Figma prototype, grouped by flow. Every screen (except S01 and
the L profile screens) has the standard header (logo, "Sarthi", EN / नेपाली) and the
**Listen** / **HELP** row — not repeated below.

Use the IDs in code comments, commits, `DECISIONS.md` and the report.
Tick **Built** when the screen works in the app.

Folder hint for `app/lib/screens/`: `auth/`, `home/`, `journey/`, `help/`, `places/`,
`history/`, `settings/`, `caregiver/`, `linking/`.

---

## S — Start (2)

| ID | Screen | Content | Actions | Built |
|---|---|---|---|---|
| S01 | Launch | Sarthi logo tile | — | ☐ |
| S02 | Who are you? | Picture cards: Traveller, Caretaker | I am travelling · I am a caretaker · Back | ☐ |

## T — Traveller account (10)

| ID | Screen | Content | Actions | Built |
|---|---|---|---|---|
| T01 | Traveller sign in | Email or mobile, password, show password | Login to Sarthi · Register / Create account · Back to role selection | ☐ |
| T02 | Enter your password | "Use the sample account to continue." | Continue with password · Try incorrect password · Forgot password? · Back · Home | ☐ |
| T03 | Try your password again | Warning picture, "That password did not match." | Try again · Ask caregiver for help | ☐ |
| T04 | Create your account | Name, email or mobile, password; person picture | Use sample details · Back | ☐ |
| T05 | Check your details | Anish, phone, password, caretaker: Mum | Create account · Edit details | ☐ |
| T06 | Reset your password | "Send a code to your saved phone." | Send demo code · Back | ☐ |
| T07 | Check your phone | Verification code 2468 | Use code 2468 · Resend code · Back | ☐ |
| T08 | A new code is ready | "Use 2468 in this demonstration." | Enter code | ☐ |
| T09 | Create a new password | "Choose a password you can remember." | Continue | ☐ |
| T10 | Share with Mum? | "Mum can see your journey steps. You can stop sharing later." | Yes, share · Not now | ☐ |

## D / N — Traveller home and new place (4)

| ID | Screen | Content | Actions | Built |
|---|---|---|---|---|
| D01 | Where are you going? | Picture cards: Home, Work / Centre, Market, New place | Recent trips · Settings | ☐ |
| N01 | Choose a new place | "Your caregiver can help save a familiar place." Library | Ask Mum to add a place · Back | ☐ |
| N02 | Ask Mum for a place | "Send a request to your caregiver." | Send request · Cancel | ☐ |
| N03 | Request sent | "Mum will help you add a place." | Back home | ☐ |

## J — Main journey: Centre, easiest route (8)

| ID | Screen | Content | Actions | Built |
|---|---|---|---|---|
| J01 | Choose your route | Easiest · 35 min (1 bus, 5 min walk) · Fastest · 28 min (2 buses) · Less walking · 40 min (1 bus, 2 min walk) | Pick a route · Back | ☐ |
| J02 | Your trip to the Centre | 1 Walk to Kalanki bus stop · 2 Take the blue microbus · 3 Get off at Ratnapark · 4 Walk to the Centre | Start trip · Change route | ☐ |
| J03 | Walk to the bus stop | STEP 1 OF 4 · "Look for Kalanki bus stop." Walking picture | I am at the stop · Pause trip | ☐ |
| J04 | Take the blue microbus | STEP 2 OF 4 · Ask: "Does this go to Ratnapark?" Bus picture | I am on the bus · Bus is late | ☐ |
| J05 | Get off at Ratnapark | STEP 3 OF 4 · "Wait until the bus stops." | I got off safely · I missed my stop | ☐ |
| J06 | Walk to the Centre | STEP 4 OF 4 · "Look for the Centre entrance." | I am at the Centre · I cannot find it | ☐ |
| J07 | You have arrived! | Star, "Well done, Anish. You are at the Centre." | Tell Mum · Finish trip | ☐ |
| J08 | Mum has been told | "I arrived at the Centre." | Finish trip | ☐ |

## P / H / B — Problems, help and pause (10)

| ID | Screen | Content | Actions | Built |
|---|---|---|---|---|
| P01 | The bus is late | "Stay at the bus stop. You can wait or ask Mum for help." | Keep waiting · Choose another route · Call Mum | ☐ |
| P02 | Wait at the bus stop | "Take your time. Tap when your bus arrives." | The bus is here · Call Mum | ☐ |
| H01 | Stay in a safe place | "Move away from traffic. Mum can help you." | Call Mum · Send help request · Return to my step | ☐ |
| H02 | Help is here | "Mum is your trusted contact." (opened by HELP) | Call Mum · I feel lost · Back | ☐ |
| H03 | Calling Mum | "Demo call. No real call is made." | Mum answered · No answer · End call | ☐ |
| H04 | Talk to Mum | "Tell Mum what you can see." | End call | ☐ |
| H05 | No answer yet | "Stay in a safe place." | Try again · Send help request | ☐ |
| H06 | Help request sent | "Mum sees your request. Stay in a safe place." | Call Mum · Back to my step | ☐ |
| B01 | Take a break | "Continue when you are ready." | Continue trip · End trip | ☐ |
| B02 | End this trip? | "Journey updates will stop." | Keep travelling · Yes, end trip | ☐ |

## Y — Traveller history (2)

| ID | Screen | Content | Actions | Built |
|---|---|---|---|---|
| Y01 | Recent trips | Kalanki → Ratnapark (Today · Arrived), Koteshwor → Chabahil (Yesterday · Arrived) | Repeat Centre trip · View last trip · Back | ☐ |
| Y02 | Trip completed | Kalanki → Ratnapark, 8:05–8:40 | Back | ☐ |

## E — Traveller settings (9)

| ID | Screen | Content | Actions | Built |
|---|---|---|---|---|
| E01 | Your settings | Language · Text size · Trusted caregiver | Sign out · Back | ☐ |
| E02 | Large text is on | "Clear pictures. Short instructions. Large buttons." | Back | ☐ |
| E03 | Your caregiver | Mum, phone 98••••5678 | Call Mum · Journey sharing · Back | ☐ |
| E04 | Share your journey | "Share travel steps with Mum only during your trip." | Turn sharing on · Turn sharing off · Back | ☐ |
| E05 | Sharing is on | "Mum can see your journey steps." | Back | ☐ |
| E06 | Sharing is off | "Mum will not receive journey updates." | Back | ☐ |
| E07 | Sign out? | "You can sign in again later." | Stay signed in · Sign out | ☐ |
| E08 | Choose your language | English · नेपाली | Back | ☐ |
| E09 | Listen to this step | "The app will read the current instruction aloud." (opened by Listen) | Back to my screen | ☐ |

## C — Caregiver (22)

| ID | Screen | Content | Actions | Built |
|---|---|---|---|---|
| C01 | Caretaker sign in | Email or mobile, password | Login to Sarthi · Register / Create account · Back to role selection | ☐ |
| C02 | Caregiver account | Mum, phone 98••••5678 | Use sample details · Create and link · Back | ☐ |
| C03 | Link a traveller | "Enter Anish's short code: SAR-4827. Anish must approve." | Send link request · Back | ☐ |
| C04 | Waiting for Anish to approve | "Anish can accept or decline." | Show accepted · Show declined | ☐ |
| C05 | Permission declined | "Anish's journey stays private." | Back | ☐ |
| C06 | Anish's journey (dashboard) | "On the blue microbus · Kalanki → Ratnapark · 8:12" | View progress · Alerts (1 new) · Saved places · More | ☐ |
| C07 | Caregiver tools | — | Call Anish · Journey history · Settings · Back | ☐ |
| C08 | Journey progress | Completed: Left home · Now: On the microbus · live authorized map, tracking and stale status | Call Anish · Check again · Back | ☑ |
| C09 | Anish needs help | "I missed my stop." Last step: Ratnapark | Call Anish · Acknowledge alert · Back | ☐ |
| C10 | Anish knows you saw it | "Contact Anish to help." | Call Anish · Back | ☐ |
| C11 | Calling Anish | "Demo call. No real call is made." | End call | ☐ |
| C12 | Saved places | Home · Kalanki, Centre · Ratnapark, Market · Asan | Add a place · Back · (tap a place → X screens) | ☐ |
| C13 | Add a place | Place name, destination, picture, familiar route | Fill sample Library · Cancel | ☐ |
| C14 | Check the place | Library · Bhrikutimandap | Save place · Edit | ☐ |
| C15 | Library saved | "The new place is ready for Anish." | View places | ☐ |
| C16 | Saved places (updated) | + Library | Back | ☐ |
| C17 | Journey history | Today · Centre · Arrived; Yesterday · Home · Arrived | View Centre trip · Back | ☐ |
| C18 | Centre trip complete | Kalanki → Ratnapark, 8:05–8:40 | Back | ☐ |
| C19 | Caregiver settings | SMS updates · Linked traveller | Sign out · Back | ☐ |
| C20 | SMS updates | "Choose whether to receive journey messages." | Enable SMS · Disable SMS · Back | ☐ |
| C21 | SMS updates on | "Preference saved." | Back | ☐ |
| C22 | SMS updates off | "In-app alerts remain on." | Back | ☐ |

## X — Caregiver: edit / remove places (10)

| ID | Screen | Actions | Built |
|---|---|---|---|
| X01 | Edit home | Save sample changes · Remove place · Back | ☐ |
| X02 | Remove home? | Keep place · Remove | ☐ |
| X03 | Place removed (home) | Back to dashboard | ☐ |
| X04 | Edit centre | Save sample changes · Remove place · Back | ☐ |
| X05 | Remove centre? | Keep place · Remove | ☐ |
| X06 | Place removed (centre) | Back to dashboard | ☐ |
| X07 | Edit market | Save sample changes · Remove place · Back | ☐ |
| X08 | Remove market? | Keep place · Remove | ☐ |
| X09 | Place removed (market) | Back to dashboard | ☐ |
| X10 | Place updated | Back | ☐ |

In the app, X01–X09 become **one** reusable Edit / Remove flow that takes the place as a parameter.

## O — Other destinations (18)

Each follows: overview → 4 steps → arrived. Step buttons: *I am at the stop / Pause*,
*I am on the bus / Need help*, *I got off / Missed my stop*, *I have arrived / Need help*.

| IDs | Destination | Bus stop to get off | Built |
|---|---|---|---|
| O01–O06 | Home (Kalanki) | Kalanki | ☐ |
| O07–O12 | Market (Asan) | Ratnapark | ☐ |
| O13–O18 | Library (Bhrikutimandap) | Ratnapark | ☐ |

In the app, all journeys (J, O, R) should use **one** step screen driven by route data.

## R — Alternative routes (7)

| ID | Screen | Content | Actions | Built |
|---|---|---|---|---|
| R01 | Faster route | 2 buses · change at Tripureshwor | Start trip · Back | ☐ |
| R02 | Walk to your stop | "Walk to Kalanki bus stop." | At the stop · Pause | ☐ |
| R03 | Take your microbus | "Ask for Tripureshwor." | I am on the bus · Need help | ☐ |
| R04 | Change at Tripureshwor | "Get off safely. Ask for the bus to Ratnapark." | On the next bus · Need help | ☐ |
| R05 | Less walking | 1 bus · nearby stop | Start trip · Back | ☐ |
| R06 | Walk to your stop | "Walk for 2 minutes." | At the stop · Pause | ☐ |
| R07 | Take your microbus | "Ask for Ratnapark." | I am on the bus · Need help | ☐ |

## NP — Nepali Centre journey (7)

Header buttons: सुन्नुहोस् (Listen) · सहयोग (Help). Check spelling against the Figma file.

| ID | Screen (Nepali) | English | Built |
|---|---|---|---|
| NP01 | कहाँ जाने? — केन्द्र, घर, बजार | Where are you going? | ☐ |
| NP02 | केन्द्र जाने यात्रा — कलंकीदेखि रत्नपार्कसम्म | Trip to the Centre | ☐ |
| NP03 | बस स्टपसम्म हिँड्नुहोस् — चरण १ / ४ | Walk to the bus stop | ☐ |
| NP04 | नीलो माइक्रोबस चढ्नुहोस् — चरण २ / ४ | Take the blue microbus | ☐ |
| NP05 | रत्नपार्कमा ओर्लनुहोस् — चरण ३ / ४ | Get off at Ratnapark | ☐ |
| NP06 | केन्द्रसम्म हिँड्नुहोस् — चरण ४ / ४ | Walk to the Centre | ☐ |
| NP07 | तपाईं आइपुग्नुभयो — राम्रो गर्नुभयो, अनिश। | You have arrived | ☐ |

In the app these are not separate screens — the same screens show Nepali text from `app_ne.arb`.

## L — Profiles and linking (8)

| ID | Screen | Content | Actions | Built |
|---|---|---|---|---|
| L01 | My profile (traveller) | Anish · Traveller; linked caretakers: Mum, Aunt | Link a caretaker · Settings · Back to home | ☐ |
| L02 | My profile (caretaker) | Mum · Caretaker; linked travellers: Anish, Maya | Link a traveller · Settings · Back to journey | ☐ |
| L03 | Link a caretaker | Short code SAR-4827, expires in 10 minutes | Share code · View link request · Back to profile | ☐ |
| L04 | Link a traveller | Enter short code | Send link request · Back to profile | ☐ |
| L05 | Request sent | "A code does not give access until the traveller approves." | See traveller approval demo · Back to profile | ☐ |
| L06 | Approve caretaker? | "Mum wants to see your journey steps. Only approve someone you know." | Yes, link caretaker · Decline request · Back to profile | ☐ |
| L07 | Accounts linked! | Anish ↔ Mum, approved by traveller | Traveller profile · Caretaker profile | ☐ |
| L08 | Maya's account | "No journey is active. You can support multiple travellers." | Back to linked travellers | ☐ |

---

## Totals

| Group | Frames |
|---|---|
| S, T, D/N, J, P/H/B, Y, E (traveller) | 45 |
| C, X (caregiver) | 32 |
| O, R (other journeys) | 25 |
| NP (Nepali) | 7 |
| L (profiles) | 8 |
| **Total** | **117** |

Because journeys, place edits and Nepali reuse the same layouts, the app needs roughly
**40 unique screens**, not 117.
