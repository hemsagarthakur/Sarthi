# Sarthi User Flows

Flows from the Figma prototype. Screen IDs match [screens.md](screens.md).
The diagrams use Mermaid (they render on GitHub and in VS Code with a Mermaid extension).

## 1. Start and sign in

```mermaid
flowchart TD
    S01[S01 Launch / logo] --> S02{S02 Who are you?}
    S02 -->|I am travelling| T01[T01 Traveller sign in]
    S02 -->|I am a caretaker| C01[C01 Caretaker sign in]
    T01 -->|Login| T02[T02 Enter your password]
    T02 -->|Correct| T10[T10 Share with Mum?]
    T02 -->|Incorrect| T03[T03 Try your password again]
    T03 -->|Try again| T02
    T03 -->|Ask caregiver| H02[H02 Help is here]
    T02 -->|Forgot password| T06[T06 Reset your password]
    T06 --> T07[T07 Check your phone] --> T09[T09 Create a new password] --> T02
    T07 -->|Resend| T08[T08 A new code is ready] --> T09
    T01 -->|Register| T04[T04 Create your account] --> T05[T05 Check your details] --> T10
    T10 -->|Yes / Not now| D01[D01 Where are you going?]
```

## 2. Traveller: main journey (Centre, easiest route)

```mermaid
flowchart TD
    D01[D01 Where are you going?] -->|One saved Work / Centre| J01[J01 Choose your route]
    D01 -->|Several saved Work / Centre places| GROUP[Choose a short-named place]
    GROUP --> J01
    J01 -->|Easiest| J02[J02 Your trip to the Centre]
    J01 -->|Fastest| R01[R01 Faster route]
    J01 -->|Less walking| R05[R05 Less walking]
    J02 -->|Start trip| J03[J03 Step 1: Walk to the bus stop]
    J03 -->|I am at the stop| J04[J04 Step 2: Take the blue microbus]
    J04 -->|I am on the bus| J05[J05 Step 3: Get off at Ratnapark]
    J05 -->|I got off safely| J06[J06 Step 4: Walk to the Centre]
    J06 -->|I am at the Centre| J07[J07 You have arrived!]
    J07 -->|Tell Mum| J08[J08 Mum has been told]
    J07 & J08 -->|Finish trip| D01
    J02 -->|Change route| J01
```

Other destinations (Home, Market, Library) follow the same pattern:
overview → 4 steps → arrived. See screens O01–O18.

## 3. Traveller: problems and help

```mermaid
flowchart TD
    J04[Step 2 on the bus] -->|Bus is late| P01[P01 The bus is late]
    P01 -->|Keep waiting| P02[P02 Wait at the bus stop]
    P02 -->|The bus is here| J04
    P01 -->|Choose another route| J01[J01 Choose your route]
    P01 & P02 -->|Call Mum| H03
    J05[Step 3] -->|I missed my stop| H01[H01 Stay in a safe place]
    J06[Step 4] -->|I cannot find it| H01
    ANY[Any screen] -->|HELP| H02[H02 Help is here]
    H02 -->|I feel lost| H01
    H01 & H02 -->|Call Mum| H03[H03 Calling Mum]
    H03 -->|Mum answered| H04[H04 Talk to Mum]
    H03 -->|No answer| H05[H05 No answer yet]
    H05 -->|Try again| H03
    H01 & H05 -->|Send help request| H06[H06 Help request sent]
    H06 & H01 -->|Back to my step| BACK[Current step]
    J03[Step 1] -->|Pause trip| B01[B01 Take a break]
    B01 -->|Continue trip| J03
    B01 -->|End trip| B02{B02 End this trip?}
    B02 -->|Yes| D01[D01 Where are you going?]
    B02 -->|Keep travelling| J03
```

## 4. Traveller: places, history, settings

```mermaid
flowchart TD
    D01[D01 Where are you going?] -->|New place| N01[N01 Choose a new place]
    N01 -->|Ask Mum to add a place| N02[N02 Ask Mum for a place] --> N03[N03 Request sent] --> D01
    D01 -->|Recent trips| Y01[Y01 Recent trips] -->|View last trip| Y02[Y02 Trip completed]
    Y01 -->|Repeat Centre trip| J02[J02 Trip overview]
    D01 -->|Settings| E01[E01 Your settings]
    E01 -->|Language| E08[E08 Choose your language]
    E01 -->|Text size| E02[E02 Large text is on]
    E01 -->|Trusted caregiver| E03[E03 Your caregiver] -->|Journey sharing| E04[E04 Share your journey]
    E04 -->|On| E05[E05 Sharing is on]
    E04 -->|Off| E06[E06 Sharing is off]
    E01 -->|Sign out| E07{E07 Sign out?}
    ANY[Any screen] -->|Listen| E09[E09 Listen to this step]
```

## 5. Caregiver

```mermaid
flowchart TD
    C01[C01 Caretaker sign in] -->|Register| C02[C02 Caregiver account]
    C02 -->|Create and link| C03[C03 Link a traveller: SAR-4827]
    C03 --> C04{C04 Waiting for Anish to approve}
    C04 -->|Declined| C05[C05 Permission declined]
    C04 -->|Accepted| C06[C06 Anish's journey]
    C01 -->|Login| C06
    C06 -->|View progress| C08[C08 Journey progress]
    C06 -->|Alerts| C09[C09 Anish needs help] -->|Acknowledge| C10[C10 Anish knows you saw it]
    C08 & C09 & C10 -->|Call Anish| C11[C11 Calling Anish]
    C06 -->|Saved places| C12[C12 Saved places]
    C12 -->|Add a place| C13[C13 Add a place] --> C14[C14 Check the place] --> C15[C15 Library saved] --> C16[C16 Saved places updated]
    C12 -->|Edit a place| X01[X01-X10 Edit / remove place]
    C06 -->|More| C07[C07 Caregiver tools]
    C07 -->|Journey history| C17[C17 Journey history] --> C18[C18 Centre trip complete]
    C07 -->|Settings| C19[C19 Caregiver settings] -->|SMS updates| C20[C20 SMS updates]
    C20 --> C21[C21 SMS on]
    C20 --> C22[C22 SMS off]
```

## 6. Profiles and linking accounts

```mermaid
flowchart LR
    L01[L01 Traveller profile] -->|Link a caretaker| L03[L03 Your short code SAR-4827]
    L02[L02 Caretaker profile] -->|Link a traveller| L04[L04 Enter short code]
    L04 --> L05[L05 Request sent]
    L03 -->|View link request| L06{L06 Approve caretaker?}
    L05 -->|Traveller approval| L06
    L06 -->|Yes| L07[L07 Accounts linked!]
    L02 -->|Maya| L08[L08 Maya's account]
```

**Privacy rule:** a link code alone gives no access — the traveller must approve,
and can unlink later.

## 7. Nepali journey

The Nepali flow (screens NP01–NP07) mirrors the Centre journey: destination →
trip overview → 4 steps → arrived, with "सुन्नुहोस्" (Listen) and "सहयोग" (Help).
