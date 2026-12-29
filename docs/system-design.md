# CaloLens: System Design

**Author:** Aslah
**Status:** v0.3. Sections 4 to 6 describe version 1.0.0 of the app
**Date:** 29 December 2026 (v0.1: 9 October 2026)

> **How to read this.** Sections 4 to 6 were brought in line with the built app on 29 December 2026. The rest is the plan behind it: sections 15, 16 and 18 are from 25 December 2026, and the research elsewhere is from 9 October 2026. What was measured is in [model-checks.md](model-checks.md). Free-tier limits, model names, package versions and store policies change often. Anything marked **[verify]** is uncertain or likely to change and should be checked against the linked source before it is relied on. Nothing here is legal advice. Licensing points should be confirmed with a lawyer or the data owner.

## Table of contents

1. Product overview
2. Competitor analysis
3. Open-source landscape
4. High-level architecture
5. AI pipeline design
6. AI provider layer (Sarvam first, other providers, on-device)
7. Food database and search
8. Local data model
9. Technology stack decision (Flutter vs React Native)
10. Core packages and tooling
11. Privacy and security model
12. Distribution: Play Store, App Store, F-Droid
13. Open-source governance
14. Evaluation and accuracy
15. Staying server-free
16. Roadmap, including the Sarvam hackathon
17. Risks
18. Open questions
19. Sources

## 1. Product overview

### 1.1 Problem

Popular AI calorie apps such as Cal AI are subscription-locked and send every meal photo to cloud AI vendors. They also hold sensitive body and diet data on central servers. Their accuracy is weaker than the marketing suggests, especially for mixed, oily and regional dishes such as Indian meals.

### 1.2 Vision

A free, open-source, privacy-first calorie and macro tracker for Android and iOS. Users can log meals in three ways:

- **Photo logging.** Snap or import a photo. AI identifies the dish and its components, the app grounds them against a real nutrition database, and the user confirms.
- **Search logging.** Search a food and dish database, or scan a barcode.
- **Voice and text logging.** Say or type something like "2 idli, sambar and coffee with sugar", in an Indian language or English.

AI is optional, and there are two kinds:

- **On the phone:** a small model reads nutrition tables, and another one, Quick match, suggests likely dishes for a photo
- **With the user's own key:** the phone calls the chosen provider directly. Sarvam AI is suggested first; Google, OpenAI, Anthropic and the user's own server remain available

A third kind was planned, a vision LLM on the phone. It is not built.

### 1.3 Goals (v1)

- Works fully offline for manual and search logging. No account is needed.
- Photo logging accuracy on par with or better than commercial apps, with an honest confidence display.
- No data leaves the device unless the user explicitly picks a cloud AI provider.
- Published on Google Play, the Apple App Store and F-Droid.
- Contributor friendly: clean architecture, documented prompts, a reproducible food database build and an evaluation harness.

### 1.4 Non-goals (v1)

- No backend, user accounts or cloud sync, in v1 or later (section 15).
- No paid tier. Users bring their own AI key or use the offline modes.
- No medical or clinical claims, and no diagnosis.
- No training of a new foundation model from scratch. We reuse open models and open data.

### 1.5 Positioning against Cal AI

| Dimension | Cal AI (as reported) | CaloLens |
| - | - | - |
| Price | Subscription. ₹999 a month or ₹2,999 a year in India (App Store list of 29 December 2026; the periods come from a third-party review of October 2026). Prices are A/B tested | Free. You pay the AI provider only if you bring your own key |
| AI | Reportedly Anthropic and OpenAI models plus RAG (TechCrunch, 2025) | Your own key, Sarvam AI suggested first, or offline models |
| Data | Cloud account. An alleged breach of 3M+ users was reported in March 2026, unconfirmed | Local-first, encrypted on the device, no account |
| Source | Closed | Open source |
| Regional food | Not documented | Indian dishes pack and local-language food names as a core feature |

## 2. Competitor analysis

### 2.1 Which app is "Calends"?

No app named "Calends" or "Calendz" was found. The reference app is almost certainly **Cal AI** (calai.app), the category leader.

### 2.2 Cal AI in detail

**Company**

- Founded by Zach Yadegari and Henry Langmack and launched in May 2024.
- MyFitnessPal acquired Cal AI. The deal closed in December 2025 and was announced in March 2026; terms were not disclosed.
- Cal AI still runs as a standalone app and now uses MyFitnessPal's food database.

**How it works**

- Photo goes to AI, which splits the meal into foods and returns calories and macros.
- Also offers barcode scan, a "describe your meal" text entry, manual foods, and Apple Health and Google Fit sync.

**Models**

- TechCrunch (March 2025) reported that Cal AI uses models from both Anthropic and OpenAI, plus retrieval over a food database.
- No newer disclosure was found.

**Depth sensing**

- The website says the phone's depth sensor estimates food volume.
- Whether this means LiDAR specifically is **unverified**.

**Accuracy claims**

- The founders claimed about 90% in 2025.
- The current FAQ says "about 80%".

**Reported scale (none audited)**

- 15M+ downloads and $30M+ annual revenue, according to MyFitnessPal.

**Incidents**

- An alleged Firebase misconfiguration in March 2026 exposed data on 3M+ users. This is unconfirmed.
- Apple removed the app in April 2026 for steering payments to Stripe outside in-app purchase, and for deceptive pricing displays. It was reinstated after fixes.

### 2.3 Competitor matrix

| App | AI logging features | Food data | Business model | Notes |
| - | - | - | - | - |
| Cal AI | Photo, depth-assisted volume, barcode, text | Now MyFitnessPal database | Hard paywall subscription | Category leader, acquired by MyFitnessPal |
| MyFitnessPal | Meal Scan, photo upload, voice log, ChatGPT Health integration (Jan 2026) | Own, 20M+ foods | Freemium. Premium $79.99/yr on its website; ₹3,099 and ₹6,700 a year in the App Store in India (29 December 2026) | Owns Cal AI |
| Lose It! | Snap It (multi-food photo), Say It (voice) | Own, about 63M items (company claim) | Freemium **[verify pricing]** | Claims AI logging is 3.5x faster (company claim) |
| MacroFactor | Photo plus text, broken into components and matched to its lab-analysed database; AI label scan (2026) | Own curated | Subscription only | Closest to the "AI identifies, database calculates" pattern |
| Cronometer | Photo logging (Gold tier), "Ingredient Suggestions" for hidden oils (Apr 2026), voice | Lab-analysed database | Freemium plus Gold, $59.99/yr (29 December 2026) | Hidden-oil prompts directly tackle the under-counting problem |
| SnapCalorie | Photo plus depth sensor plus human review; claims under 20% error | In-house set of 5K weighed meals | **[verify]** | Co-founder co-authored Nutrition5k; founder admits a US food bias |
| Foodvisor | Photo, barcode, nutritionist plans | Own | In-app purchases $14.99 to $89.99 | App Store label shows tracking identifiers |
| Yazio | AI photo, barcode, manual | Own | Freemium **[verify]** | Large user base (company claim) |
| Lifesum | Photo, voice and text tracker (Feb 2025) | Own | Freemium | Claims GDPR compliance |
| HealthifyMe (India) | Snap: GPT-4 Vision plus proprietary models; embeddings map dish names to its database | 150K Indian foods (2023 figure) | From ₹399/month | Runs on-device food detection before upload; human review of misses |
| Ladder (2025) | Photo, barcode, text and voice; a chain of models with fallbacks | Partner international database | Part of a $29.99/month membership | Says default AI models are "US-centric" |
| Welling | Chat, voice, photo, label, barcode, AI coach | **[verify]** | Annual plans of about $59 to $119.99 | Tracking identifiers declared |

### 2.4 What the accuracy research says

| Study | Finding |
| - | - |
| NIH/NIDDK, NUTRITION 2026 abstract (not yet peer reviewed) | Cal AI, MyFitnessPal, Lose It! and Appediet all **underestimated about 250 to 345 kcal per meal** and about 30 g of fat on weighed meals. High-fat meals were the worst |
| Nutrition5k (Google, CVPR 2021) | A depth-aware model reached 16.5% calorie error, against 26.1% for RGB only. **Depth helps a lot** |
| Rodríguez-Jiménez et al., *Nutrients* 2025 | Image-only LLM had about 28 to 35% MAPE. **Adding ingredient or text context improved accuracy** |
| Fridolfsson et al. 2025 | LLMs had about 40% or more error on weight and energy. Error grows with portion size. Protein error was high |
| O'Hara et al. 2024 (GPT-4) | Systematic underestimation across most nutrients |
| Coburn et al. 2025 (ACETADA) | Metadata such as meal time, venue and item list reduced error |
| Lo et al. 2023 | Naming the cuisine in the prompt improved recognition of regional dishes |

### 2.5 Gaps we can exploit

1. **Hidden fats and oils.** Ask about cooking oil, ghee, butter and sugar every time a dish is likely to contain them.
2. **Regional dishes.** No published benchmark covers Indian thalis or multi-dish plates. A curated Indian dish pack and local-language names would set us apart.
3. **Portion size.** This is the biggest source of error. Use household measures (katori, cup, piece, ladle), reference objects and, later, depth.
4. **Privacy.** Local-first, no account, no tracking SDKs, and on-device AI.
5. **Price and dark patterns.** Free and open. No paywall and no tricks.
6. **Honest uncertainty.** Show confidence and ranges instead of fake precision.

## 3. Open-source landscape

### 3.1 Existing open-source apps

| App | License | Stack | What we can reuse | Fork? |
| - | - | - | - | - |
| OpenNutriTracker | GPL-3.0 | Flutter, bloc, encrypted Hive | Diary UI patterns, barcode flow, multi-source food schema; has an experimental bring-your-own-key AI assist | Reference. Code is now licence-compatible, but see section 13.1 before copying |
| Energize | AGPL-3.0 | Flutter | Micronutrient patterns, encrypted WebDAV backup, F-Droid build experience | Reference. Same licence, but see section 13.1 before copying |
| Waistline | GPL-3.0 | Cordova | Older reference | No |
| Fud AI | **MIT** | Native Swift and Kotlin | Bring-your-own-key across 13 providers, JSON nutrition output that the user edits, provider fallback | Not Flutter, but its prompts and provider ideas are reusable under MIT |
| wger (nutrition module) | AGPL-3.0 with an app store exception | Flutter plus a REST server | Meal plan module | Reference only |
| Google AI Edge Gallery | Apache-2.0 | Android and iOS | Working on-device "Ask Image" with Gemma 4 | Reference for on-device integration |

**Gap:** no mature open-source app was found that does food-photo recognition **on the device**. That is a clear differentiator.

**Recommendation:** start a new codebase rather than forking. Borrow ideas freely. Prefer copying from MIT or Apache projects, because copied GPL or AGPL code can complicate app store release (section 13.1).

### 3.2 Nutrition databases

| Source | License | Use in app | Notes |
| - | - | - | - |
| USDA FoodData Central | CC0 (public domain) | **Bundle** Foundation, SR Legacy and FNDDS subsets | Safest to bundle. The API needs a data.gov key; never ship a key in the app |
| Open Food Facts (OFF) | Database ODbL 1.0, records DbCL, images CC BY-SA 3.0 | Online barcode lookup and search by name after a tap, with a local cache; optional downloadable regional packs | API limits: 15 product reads/min and 10 searches/min. A custom User-Agent is required. Keep OFF data in a separate table because of share-alike |
| UK CoFID 2021 | Open Government Licence v3.0 | **Bundle**, with the credit it asks for | About 2,600 foods. Carbs leave out fibre |
| IFCT 2017 (ICMR-NIN) | **No open license found** | Only after written permission from NIN | 528 key Indian foods |
| Indian Nutrient Databank (INDB) | **No license on the repo** | Only after the authors agree | 1,014 Indian recipes and 1,095 raw foods. Contact the authors |
| CoFID (UK) | Possibly Open Government Licence v3 **[verify]** | Optional pack | Check whether the licence covers the dataset |
| German BLS | CC BY 4.0 | Optional pack | Used by OpenNutriTracker |

**Fallback for Indian dishes if NIN or INDB permission is slow:** build a community "recipe pack". Each dish is defined as ingredients with grams, using USDA ingredients, and its nutrition is computed by the build script. That stays CC0-compatible and is open to review.

### 3.3 Food image datasets (for evaluation and fine-tuning)

| Dataset | License | Use |
| - | - | - |
| Nutrition5k | CC BY 4.0 | Best open dataset for calorie and portion evaluation (RGB plus depth plus weighed nutrition) |
| Food-101 | No license stated | Research only; avoid shipping derived weights |
| UECFood-256 | Non-commercial research | Research only |
| Khana (2025, 80 Indian dishes) | No license stated | Ask the authors |
| IIIT-H Indian Thali and Weight datasets (2025) | Release status unclear | Reference pipeline: segment, classify, weigh, look up |
| MM-Food-100K | No license stated | Ask the authors |

### 3.4 Open models

| Model | License | On-device? | Role |
| - | - | - | - |
| **Gemma 4 E2B / E4B** (released Apr 2026) | Apache-2.0 | Yes. Google lists about 1.1 GB (E2B) and 2.5 GB (E4B) of memory with LiteRT-LM | Candidate on-device vision model; test against small Qwen3.5 models |
| Gemma 3n E2B / E4B | Gemma Terms of Use | Yes | Fallback for older runtimes |
| Qwen3-VL-2B | Apache-2.0 | Yes, via llama.cpp **[verify runtime support]** | Alternative |
| SmolVLM2 (256M to 2.2B) | Apache-2.0 | Yes | Low-end devices and a "is this food?" gate |
| Moondream2 | Apache-2.0 | Yes | Alternative (Moondream 3 is BSL 1.1, so avoid) |
| **SigLIP 2 base** | Apache-2.0 | Yes. A published Android image encoder is 185 MB, with reported times of about 14 ms (Galaxy S26 GPU) to 60 ms (Pixel 8a GPU) **[verify on our phone]** | **Quick match**: compares a photo with our dish list |
| Qwen3.5 2B / 4B | Apache-2.0 | Yes; about 1.5 GB and 3 GB at 4-bit, per one third-party article **[verify]** | Test against Gemma 4 E2B |
| SAM 2.1 Tiny | Apache-2.0 | Possible | Segmenting food items (phase 5) |
| Depth Anything V2 **Small** | Apache-2.0 (Base and Large are non-commercial) | Yes (Core ML and NCNN ports) | Monocular depth for portion estimation (phase 5) |
| Ultralytics YOLO | AGPL-3.0 | Yes | Licence now compatible, but not needed for the current design |
| MedGemma, PaliGemma 2 | HAI-DEF, Gemma terms | | Not a fit (medical imaging, or needs fine-tuning) |

**Runtimes**

- **LiteRT-LM** is Google's current on-device runtime. Its Android support is mature with GPU and NPU paths; iOS is in early preview **[verify]**.
- The MediaPipe LLM Inference API is in maintenance-only mode.
- llama.cpp (multimodal through libmtmd) and ExecuTorch are the alternatives.

## 4. High-level architecture

### 4.1 Principles

1. **No middleman server, ever.** The project runs no backend. The phone stores the data, does the calculations and calls the user's chosen AI provider directly with the user's own key.
2. **Ground the numbers in data.** AI identifies dishes and portions. The **food database and plain code calculate the nutrients**. Nutrient values written by an AI are a labelled fallback only.
3. **Sarvam first, never Sarvam only.** Sarvam AI is the first suggestion at setup. Every provider sits behind the same interfaces, so the user can switch.
4. **Several small jobs, not one big prompt.** Seven AI jobs each have their own model and provider: photo, words, decision from a photo, decision from words, summary, speech and voice. The engine on the phone calls them in a fixed order and checks every answer. The models never call each other and choose no steps themselves. Without a key, the app never sends anything to an AI provider.
5. **Explicit consent.** Nothing goes to an AI provider without consent for that provider. Looking up a barcode and loading food pictures have their own switches.
6. **Graceful degradation.** Without any AI, the app still works through search, recent foods and favourites. Barcode lookup works for products already cached.

### 4.2 Component diagram

![You give a voice note, photo, packet or words. The phone leads every step: the engine, the food search, two small models, fixed rules, the calculation, the check of the summary and the encrypted diary. Sarvam's API answers with Saaras, Gemma 4, Prism, Clef and Bulbul](images/system.png)

```mermaid
flowchart TB
  subgraph Phone[On the phone]
    Input[Voice, photo, words, packet or search]
    Engine[Engine: which model does which job]
    Label[PP-OCRv6 tiny and label code]
    Bar[ZXing barcode reader]
    Quick[Quick match: SigLIP 2]
    Parser[Rules for typed meals]
    Match[Food database search]
    Rules[Fixed rules]
    Calc[Nutrition and range in code]
    Review[User confirms or corrects]
    Diary[(Encrypted diary)]
    Guard[Check of the summary]
    Keys[(Keystore)]
  end
  subgraph Direct[Called directly by the phone, no project server]
    Hear[Speech: Saaras v4]
    Name[Naming: Gemma 4]
    Decide[Decisions: Prism or Clef]
    Sum[Summary: Gemma 4]
    Speak[Voice: Bulbul v4 Flash]
    OFF[Open Food Facts: barcode, or a word after a tap]
    PIC[jsDelivr or GitHub: pictures of foods]
  end
  Input --> Engine
  Keys --> Engine
  Engine --> Hear --> Name
  Engine --> Name
  Input --> Parser --> Match
  Input --> Quick --> Match
  Input --> Label --> Review
  Input --> Bar --> OFF --> Review
  Name --> Match
  Match --> Decide --> Calc
  Match --> Rules --> Calc
  Calc --> Review --> Diary
  Diary --> Sum --> Guard --> Speak
  PIC --> Match
```

The models named are the defaults with a Sarvam key. When a decision model fails or none is set, the fixed rules answer and the app asks the user more. Without a model for the summary, or when the check fails, the numbers stay on the page and a fixed sentence can be read aloud.

### 4.3 Layering

**Presentation.** Flutter widgets, Riverpod providers and go_router. No business logic.

**Domain.** Pure Dart use cases and entities with no Flutter imports, which makes them easy to unit test. Examples:

- `MealAnalysis`, `FoodMatch`, `PortionEstimate`
- `LogEntry`, `NutrientVector`

**Data.** Repositories and adapters:

- provider adapters (section 6.1)
- the Drift DAOs
- the Open Food Facts client
- the health bridge

**Platform.** Camera, secure storage, file system, model download and health APIs.

Feature folders: `features/photo_log`, `features/search`, `features/diary`, `features/ai_providers`, `features/settings`, `features/onboarding`. Shared code lives in `core/`.

### 4.4 Onboarding

The first start asks one thing on each page and sets up the app with the answers (`features/onboarding/`).

- **Pages.** `Answers.pages` lists the pages that apply, in their order. Without training days there is no plan page. Without age, height and weight there is no goal, unless someone types their own number. Under 18 the pages for body fat, daily movement, the aim and the goal are left out. The age is stored for them too, so that they stay left out later, and a goal set before is removed, with undo.
- **New to calories or not.** The setting `new_to_calories` decides whether the four pages that explain are in the list. The practice of logging a meal is always there. Its foods, amounts and calories come from the food table, it asks no AI, and nothing of it is stored. The dishes that balance a spoon of oil are fixed in `spoonOfOil`, and a test compares them with the table.
- **One calculator.** The goal page and the onboarding share `GoalForm`, which holds the answers, checks them, works out the goal and saves it with a way back. A test compares both results.
- **What is stored when.** Language, units and switches at once. Answers with each "Next", as long as there is no goal yet. The plan and the goal on their own pages. The first plate only becomes a meal with "I really ate this".
- **Going on later.** The setting `start_page` remembers the page when the app is closed. It stays on this phone and is not in a backup.
- **Playing it again.** `/again` opens the same pages with the answers filled in. Nothing is written unless an answer changed. A test plays it through and compares everything that is stored.
- **The dots.** `Stage` moves three circles with springs, gravity and collisions in one painter, without rebuilding the page. Its clock stops when they rest, and never runs when the phone asks for less motion.
- **Nothing is sent.** The onboarding needs no internet and asks for no permission of the phone. Only "Connect" on the page about photos and voice opens the AI setup with its own consent.

### 4.5 Reminders

Reminders are made on the phone. There is no push service and no server (`core/reminders.dart`, `features/reminders/`).

- **One function decides.** `planReminders` gets the settings, what the diary says and the time, and returns the reminders to come. It reads and changes nothing, so tests cover it with fixed clocks.
- **What it reads from the diary:** which meals were logged when, days with a workout or a weight, the days that count for a check-in, the plan that is followed and its next workout. It never sees a food or a weight.
- **When it runs.** `ReminderKeeper` plans anew after each change in the diary or the settings, when the app comes to the front or leaves it, at midnight and in another language. It hands the phone only what is new or changed and takes back what is no longer true. It never clears everything first, because the phone may end the app at the moment it is left, and the reminders would be gone. A message for a weight, a check-in or a backup goes as soon as that is done. After a restart of the phone, `BootReceiver` first drops the reminders whose time has passed, so that they do not all come at once. While the app is closed, none of our code runs. With everything off it does not even start the plugin.
- **How far ahead.** Meals for a week after the last meal, workouts for a week after the last meal or workout. Weight, check-in and backup only once each. So a person who stops using the app is not reminded for ever.
- **The time of a meal** is the middle of the times it was first logged in the last four weeks, plus 45 minutes. Meals added on another day do not count. With fewer than three such days it is 10:00, 14:00 or 21:00. A meal that was not logged once in 14 days with meals gets none.
- **Exact times** need a permission since Android 14, which is only asked for with the switch for the end of a rest. That signal is planned only while the app is not in front, and only at an exact time, because a late one would disturb the next set. The other reminders use exact times too once that is allowed. Without it, Android may wait up to an hour while the phone lies unused, and shows them soon after someone picks it up.
- **What is stored.** The switches and times (`reminders`) and the day of the last backup (`last_backup`) stay on this phone and are not in a backup, because a new phone has to be asked again. The length of a rest (`rest_seconds`) is in it.

### 4.6 Ways in from outside the app

`MainActivity` never reads what another app puts into an intent. Two small activities write to `Doors` in the same process, and the app asks for it when it is ready (`features/log/doors.dart`):

- `WayActivity` belongs to the shortcuts on the app icon: photo, speaking and scanning, with names in the language of the app. Other apps cannot start it.
- `ShareActivity` takes one shared picture, up to 40 MB, and leaves a copy in the temporary folder. The copy is deleted once the photo is read. Sharing on iOS needs an extension and does not exist yet.

Before the onboarding is finished, both wait for its end.

## 5. AI pipeline design

### 5.1 Two kinds of model, used together

A **System One decision model** answers fixed questions about an input. It returns a probability for each option and writes no text. It can answer yes or no, pick one option from a list, or place something on an ordered scale. It cannot name a dish that is not in the list, and it cannot return a free number such as "183 g".

An **LLM** can name anything and write a summary, but its stated confidence is less dependable. The two therefore do different jobs:

| Step | Order | Model type | Job |
| - | - | - | - |
| 1. Name | Before | Vision LLM, or speech-to-text plus LLM | List each dish or item in open wording |
| 2. Match | Before | None (search on the phone) | Find up to 6 database candidates per item |
| 3. Decide | Middle, all questions in one call per meal | Decision model | Pick the candidate and the hidden-fat level, for photos also the portion size, with probabilities |
| 4. Calculate | Middle | None (code) | Portion grams x nutrients per 100 g / 100 |
| 5. Confirm | Middle | None (user) | Correct anything, starting with the least certain answers |
| 6. Summarise | After | Text LLM | Explain the confirmed numbers in the user's language |

**Do not ask a decision model for calories directly.** It could only choose a calorie band, and the user could not see where the number came from. A band can still be a cross-check in testing.

### 5.2 Photo flow with a Sarvam key

```mermaid
sequenceDiagram
  participant U as User
  participant App as App on the phone
  participant V as Gemma 4 on Sarvam API
  participant DB as Food database on the phone
  participant D as Clef on Sarvam API
  participant S as Gemma 4 on Sarvam API
  U->>App: Take or import a photo
  App->>App: Resize, strip EXIF and GPS
  App->>U: Consent check on first use
  App->>V: Photo plus meal time and optional note
  V->>App: JSON list of items, components, rough grams
  App->>DB: Search each item, including local names
  DB->>App: Candidate foods per item
  App->>D: Photo plus typed questions for all items
  D->>App: Probability for every option
  App->>App: Calculate nutrition and range
  App->>U: Review screen, least certain answers first
  U->>App: Confirm or edit
  App->>S: Confirmed numbers only, no photo
  S->>App: Short summary in the user's language
  App->>App: Check numbers and script, or leave the summary out
```

### 5.3 Stages

**Before the photo: the live camera (from version 0.16.0)**

- The page opens the camera at once (`features/log/meal_camera.dart`, package `camera`). The pictures of the live camera stay in memory on the phone. Only the photo of the shutter goes on.
- `HintJudge` (`features/log/camera_hint.dart`) gives at most one hint. Brightness comes from one live picture about every 3 seconds, because each one sets the camera up again. The angle comes from the motion sensor (`sensors_plus`), which gives three quick readings every 600 ms and rests in between: below 20 degrees of tilt the phone looks straight down and hides the height of the food, above 78 degrees it is almost level with the table. Two looks in a row have to agree. These are starting values, not measured on meals. Studies often photograph food at about 45 degrees, but we found none that compares that angle with a photo from above, so the hint is only advice.
- There is no hint for a plate that is cut off. A small model for it was wrong too often, see [model-checks.md](model-checks.md).
- The same sensor turns the photo upright, also when the phone was held upside down.
- After the shutter a ring closes for 3 seconds, and then the photo goes to the provider. Quick notes such as "Home-made" go along as English text. The photo can be taken back until the ring is closed. There is no ring with a screen reader or without a provider.
- A photo that another app shares comes in through `ShareActivity`, one at a time. It gets the same ring.

**Stage 0: prepare the photo (on the phone, always)**

- Resize to a longest side of about 1024 px (a tuning value) and re-encode as JPEG.
- **Strip EXIF metadata, especially GPS location**, before anything leaves the phone.
- Sarvam's API accepts photos only as base64 data inside the request, not as web links. A chat request may be at most 10 MB in total.

**Stage 1: name the items**

The prompt asks the vision LLM to:

- list each distinct item with an English name, an optional local name (for example "puttu", "avial", "dal tadka") and the cuisine
- list visible components and the likely cooking method
- estimate grams for the portion **visible in the photo**, not a standard serving
- return no calorie totals

The meal slot and the user's note and cuisine preference go into the prompt. Prompts are versioned files in the repository.

**Stage 2: match to the food database (on the phone)**

1. Exact or alias match, including Malayalam, Hindi, Tamil and other local names.
2. Full-text prefix search (SQLite FTS5).
3. A boost for the user's cuisine pack, recent foods and favourites.

If nothing matches, the item is offered as a custom food, with any AI nutrient values labelled "AI estimate".

**Stage 3: decide**

One decision request carries the questions for every item:

| Question | Type | Example options |
| - | - | - |
| Which database dish is this? | choice | the candidates from stage 2, plus "none of these" |
| How much is there? | score | 1/4, 1/2, 1, 1 1/2, 2 or 3 katori (or pieces, cups, ladles) |
| How much oil or ghee is likely? | score | none, little, normal, a lot |
| Is part of the food hidden? | noul (yes/no) | |

- Portion levels map to grams through the `servings` of each food, which store a weight per dish and measure.
- The rough grams from stage 1 are a second opinion. If the two differ by a lot, the app asks the user.
- **Thresholds are set from our own test photos**, not from vendor claims. A starting point is to preselect an answer above 0.8 and ask the user below it. These are proposals to tune.
- Photos show the top surface only, so hidden oil remains a guess. The app always shows the oil and ghee choice for dishes usually cooked in fat.

**Stage 4: calculate**

- Nutrients = per-100 g values x grams / 100, summed per item and per meal.
- Show a **range** (for example 520 to 640 kcal). Its width depends on how the amount was given: 10% for weighed food, 20% for a household measure, 25% for typed or spoken amounts and 35% for a photo. These are assumptions (`estimate.dart`) until we have weighed enough meals to measure the error.

**Stage 5: confirm**

Every field can be edited. Corrections stay on the phone unless the user exports them.

**Stage 6: summarise**

The LLM receives confirmed numbers and goals, writes two or three sentences and may not change a number. It gives no diagnosis or medical advice. The offline version uses a template.

### 5.4 Voice and text logging

This is where Sarvam's own models are the strongest fit, because the input is Indian-language speech and text.

1. **Speech:** Saaras v4 turns speech into text. Its documentation lists 22 Indian languages plus English, with a mode for mixed-language speech.
2. **Items:** Gemma 4, called through Sarvam's API, turns "2 idli, sambar and filter coffee with sugar" into the item list. A rule-based parser handles simple entries offline.
3. **Decide:** Sarvam Prism picks between database candidates and reads what was said about oil. It is text only. The amount comes from step 2, or it is one usual serving and the app asks.
4. **Reply:** Gemma 4 writes the summary, code checks it (`summary_guard.dart`), and Bulbul can read it aloud.

The microphone starts when the page opens and stops about two seconds after the last word. `QuietJudge` (`features/log/quiet.dart`) compares the loudness of each moment with the quietest and the loudest ones of the same recording. When it cannot tell the voice from the noise, it waits for the button. When nobody speaks for about 8 seconds, the recording is deleted and nothing is sent. The setting `types_meals` remembers whether the keyboard or the microphone was used last.

The first plan had Sarvam 105B for the items and the summary. In [our checks](model-checks.md) Gemma 4 kept numbers and language more often, so it is the default for both. Prism is documented for 10 Indian languages plus English, fewer than Saaras. Summaries come in the same 11 languages.

### 5.5 Item schema

This is the smallest format every LLM adapter must return. It is validated on the phone.

```json
{
  "is_food": true,
  "items": [
    {
      "name": "dal tadka",
      "local_name": "dal",
      "cuisine": "north_indian",
      "components": ["toor dal", "ghee", "cumin", "tomato"],
      "cooking_method": "tempered",
      "portion_value": 1,
      "portion_unit": "katori",
      "estimated_grams": 180,
      "hidden_fat_likely": true
    }
  ],
  "notes": "Rice partially hidden under dal"
}
```

Reject or flag grams outside 1 to 2000 and any energy density above 900 kcal per 100 g. If parsing fails, retry once, then let the user choose another provider or enter the meal by hand.

### 5.6 On the phone, without internet

| Job | How | Status |
| - | - | - |
| Read a nutrition table | PP-OCRv6 tiny finds the lines (1.0 MB) and reads them (1.2 MB, and a copy of the same size for short lines) on LiteRT. Our code in `food_core/label.dart` sorts rows and columns, converts units and marks what does not add up | In the app since 0.11.0. Of 262 values on 45 new labels, 89.3% were right and 2.3% wrong without a mark |
| Read a barcode | ZXing, which is code and not AI | In the app |
| Recognise a dish | Quick match: SigLIP 2 (185 MB, optional download) compares the photo with 113 foods, and the user picks | Right first on 69 of 72 clear web photos on a computer. Not yet seen working on a real phone |
| Understand a typed meal | Rules in `food_core/text_parser.dart` | In the app |
| Decide amount and oil | Fixed rules, then the user | In the app |
| Vision LLM on the phone | Gemma 4 E2B or a small Qwen3.5 model | Not built. Gemma 4 E4B scored 0.40 F1 against 0.77 for GPT-4o on 200 mostly Italian meal photos |

**Laya** (Apache-2.0, about 0.4B parameters) is the open decision model small enough to consider for phones. Its own model card reports near-chance scores for the base checkpoints on typed decisions and over-confident probabilities. Its published ONNX build is about 1.7 GB, and no phone results were found. Treat it as an experiment for offline text decisions after fine-tuning, not as a dependency.

## 6. AI provider layer

### 6.1 Interfaces

```dart
abstract interface class MealNamer {        // vision or text LLM
  Future<MealItems> fromPhoto(ImageInput img, AnalysisContext ctx);
  Future<MealItems> fromText(String text, AnalysisContext ctx);
}

abstract interface class DecisionModel {    // System One model
  Future<List<Decision>> decide(DecisionState state, List<Question> questions);
}

abstract interface class Summariser {
  Future<String> summarise(ConfirmedMeal meal, String language);
}

abstract interface class LabelCopier {      // a nutrition table, on request
  Future<PrintedLabel> copyLabel(ImageInput image);
}

abstract interface class Transcriber {
  Future<String> transcribe(AudioInput audio);
}

abstract interface class Speaker {
  Future<Uint8List> speak(String text, String languageCode);
}
```

A provider also has a check for the key, a list of its models, and `NutrientEstimator` for foods that are in no table. If a provider has no decision model, its LLM answers the same typed questions as JSON. Those confidence values are treated as weaker.

### 6.2 Sarvam AI: the first suggestion

One Sarvam key covers all seven jobs:

| Job | Model on the Sarvam API | Made by | Price before GST |
| - | - | - | - |
| Speech to text | Saaras v4 (`saaras:v4`) | Sarvam | Rs 0.49 per minute |
| Parse text, write summary | Gemma 4 31B (`gemma4`) | **Google** | Rs 35 in, Rs 90 out per 1M tokens |
| The same, if chosen on the Engine page | Sarvam 105B (`sarvam-105b`) | Sarvam | Rs 10 in, Rs 25 out per 1M tokens (introductory) |
| Decide from text | Sarvam Prism (`sarvam-prism`) | Sarvam | Rs 4 per 1M input tokens |
| Read text aloud | Bulbul v4 Flash (`bulbul:v4-flash`) | Sarvam | Rs 2 per 1,000 characters |
| Copy a nutrition table, only after a tap on "Read with Sarvam AI" | Gemma 4 31B (`gemma4`) | **Google** | As above |
| **Name dishes in a photo** | Gemma 4 31B (`gemma4`) | **Google** | Rs 35 in, Rs 90 out per 1M tokens (Gemma) |
| **Decide from a photo** | Clef (`clef`) | **Cloudflare** | Rs 20 per 1M input tokens |

**The limit to state plainly:** Sarvam's own models do not recognise meals in photos. Sarvam 105B and Prism are text only, and Sarvam Vision is documented for documents. Meal photos go to open models made by others and served through Sarvam's API. No published result was found for any of these models on Indian meal photos, so "best for Indian food photos" is untested.

Sarvam's Indian-language strength is better supported. Sarvam reports 82.5 for Prism on its own Indian-language test, but that is the company's own figure.

**Measured cost:** about Rs 0.06 for a typed meal, Rs 0.11 for a photo and Rs 0.14 for a spoken meal, before GST and with the summary, on 16 example meals ([how it was measured](model-checks.md#what-a-meal-costs)). The Rs 100 credit for verified users would cover roughly 950 photo meals. Reading a summary aloud adds about Rs 0.32 for 160 characters, more than the rest of the meal, so it stays optional and starts only on a tap.

### 6.3 Other providers

| Provider | Naming | Decisions | Position |
| - | - | - | - |
| OpenAI | Yes | A hosted Decisions API exists; image support **[verify]** | Supported. GPT-4o led one food-photo benchmark. No official policy on users' own keys was found |
| Anthropic | Yes | Through typed JSON | Supported. Needs a native adapter. Terms on users' own keys **[verify]** |
| Gemini | Yes | Gemini Decision 2 accepts images, with a free tier | Offered from version 0.6.0, on the user's own key. Its API terms still say "not for consumer use", and free keys may be used for training and read by people. The app says both before the user agrees. **[verify]** with Google before a store release |
| OpenRouter | Depends on the model | **[verify]** | Optional. It is itself a middleman between the user and the model |
| Custom address | Any OpenAI-compatible model | Any server that accepts the same typed questions | For people who run models on their own computer |

### 6.4 Decision models compared

| Model | Open weights | Reads photos | Runs on a phone | Role |
| - | - | - | - | - |
| Clef (27B) | Yes, Apache-2.0 | Yes | No | **Photo decisions, through Sarvam** |
| Sarvam Prism (105B) | Yes, Apache-2.0 | No | No | **Text and voice decisions** |
| Gemini Decision 1 | No | Yes | No | Comparison in testing |
| Clef-flash (9B) | Yes, Apache-2.0 | Yes | Unlikely; no phone results found | Self-hosted option |
| Laya (about 0.4B) | Yes, Apache-2.0 | Its notes claim so; **[verify]** | Possibly; unproven | Offline experiment |

### 6.5 Choosing a provider

- From version 0.6.0 every job has its own provider and model (`app/lib/core/engine.dart`). A setup is a map from job to provider and model. A job without one is done by the phone or left out. The suggested setups are made from the keys that work, and prefer one company for both looks at a photo.
- The models in the picker come from two places: the ones a release was built with (`knownModels` of each provider) and the provider's own list, asked for when the picker opens. Models only on the second are marked as untried.
- Setup offers "Use Sarvam AI" first, then "Choose another provider", then "Continue offline".
- If a call fails, the app says why and offers the next option. It does not send the photo to a second provider without asking.
- The model for Quick match is an optional download with a checksum. The models for nutrition tables come with the app.

### 6.6 Keys and data

- Keys live only in the iPhone Keychain or Android Keystore. They are never logged, exported or backed up.
- The app contains **no project key**. Sarvam and Google both warn against placing keys in client apps. Here each person enters only their own key, which limits the damage, but a compromised phone could still expose it.
- Sarvam's licence says keys must be kept confidential and does not address user-supplied keys in third-party apps. **Ask Sarvam to confirm this is allowed**; the hackathon Discord is a good place.
- Sarvam's documents conflict on training. Its privacy policy says content is used for training unless the user opts out. Its end user licence says inputs are not used unless the user opts in. Until Sarvam clarifies, the consent screen should say so and point to the opt-out setting.
- No spending cap was found in Sarvam's key documentation **[verify in the dashboard]**. Show an estimated running cost in the app.

## 7. Food database and search

### 7.1 Build pipeline (reproducible, in the repo)

```
tools/food_db_builder/
  sources/        # download scripts with pinned versions and checksums
  transforms/     # normalise units, map nutrient IDs, dedupe
  recipes/        # community recipe pack (dish = ingredients x grams), YAML
  aliases/        # multilingual names: ml, hi, ta, te, kn, bn, ...
  servings/       # household measures per dish (katori, piece, ladle)
  output/         # versioned SQLite packs plus manifest with licences
```

Build steps:

1. Download the USDA FoodData Central bulk files (CC0) at a pinned release.
2. Normalise everything to per-100 g for a core nutrient set: energy, protein, carbs, fat, fibre, sugar, sodium, saturated fat, plus optional micronutrients.
3. Compile recipe YAML into dish nutrients using ingredient weights and cooking yield factors.
4. Generate separate packs with their own licence metadata:
   - `core-usda.sqlite` (CC0)
   - `pack-indian.sqlite` (community recipes, CC0 or CC BY; plus IFCT or INDB data only if permission is granted)
   - `pack-off-<region>.sqlite` (ODbL, kept separate)
5. CI publishes the packs as release assets. The app bundles the core pack and downloads regional packs on demand.

### 7.2 Search design

- Local SQLite FTS5 with prefix matching, over name plus aliases.
- Ranking: exact alias match, then user history frequency, then the cuisine pack boost, then FTS rank.
- Typo tolerance: trigram or fuzzy fallback **[evaluate FTS5 trigram tokenizer]**.
- **Do not** search as you type against the Open Food Facts API. Its search limit is 10 per minute. Search locally, and call OFF only for a barcode or after a tap on "Search packaged foods online", at most 8 times a minute.
- Recent, favourite and "same as yesterday" meals cover most real logging.

### 7.3 Scanning a packet

One page and one camera for the barcode and the nutrition table.

1. Scan with a ZXing-based scanner in every build (section 13.1).
2. Look in the local cache, then call the OFF product API with a proper User-Agent.
3. If the product or its values are missing, the camera stays open for the nutrition table. The food is linked to the barcode, so the next scan finds it.
4. The table is read on the device. PP-OCRv6 tiny on LiteRT finds the lines and reads them (`app/lib/features/scan`). Plain Dart in `packages/food_core/lib/src/label.dart` finds the rows and the "per 100 g" column, converts serving, kJ and salt, and marks what does not fit together. Several camera pictures are compared. Short lines use a half-width copy of the reader, and only the lines of the table that need it are read a second time. While it reads, the page draws a border around the table and lights up each row that was read.
5. The food form opens with the numbers beside the photo. Nothing is saved before the user checks it. The photo of the table is then deleted.
6. If the table cannot be read, the user can send that photo to their own provider with one tap. It may only copy what is printed, and the same checks and the same form follow. It never happens without the tap.
7. Later: a guided "contribute to Open Food Facts" flow (this needs user consent and an OFF account; phase 5).

## 8. Local data model

Drift (SQLite) tables, simplified:

| Table | Key columns |
| - | - |
| `food_items` | id, source (usda, off, recipe, user, ai_estimate), source_ref, name, brand, cuisine, kcal_100g, protein_100g, carbs_100g, fat_100g, fiber_100g, sugar_100g, sodium_100g, extra_nutrients_json, pack_id |
| `food_aliases` | food_id, alias, lang |
| `servings` | food_id, label (katori, piece, cup), grams |
| `meals` | id, logged_at, meal_slot, photo_path (nullable), note, ai_run_id (nullable) |
| `meal_entries` | id, meal_id, food_id, grams, kcal, protein, carbs, fat, fiber, origin (db_match, ai_estimate, manual, barcode), confidence |
| `ai_runs` | id, provider_id, model, prompt_version, latency_ms, raw_response_json, edited_by_user, created_at |
| `corrections` | ai_run_id, field, ai_value, user_value |
| `goals` | kcal_target, macro_split, start_date, method |
| `body_metrics` | date, weight_kg, optional fields |
| `water_logs`, `settings`, `provider_config` | `provider_config` stores order, model and enabled flags only, **never keys** |

Database notes:

- **Encrypt the database** with SQLCipher. The key is held in secure storage.
- Photos are optional to keep. If kept, they go in app-private storage. Offer "delete photo after logging" as the default.
- Use Drift migrations with tests. The schema version is tracked in CI.

## 9. Technology stack decision: Flutter vs React Native

### 9.1 Comparison

| Criterion | Flutter | React Native |
| - | - | - |
| On-device vision LLM | `flutter_edge_ai` (successor to `flutter_gemma`, MIT) supports LiteRT-LM, MediaPipe, ONNX and OS models; image input with Gemma 4, Gemma 3n, SmolVLM2 and Qwen2-VL. **Risk:** renamed days ago, single publisher | `llama.rn` (vision through mtmd, JSON schema to grammar for structured output); `react-native-executorch` (needs iOS 17+ and Android 13+) |
| Local database | **Drift**: actively maintained, SQLite, type-safe, migrations. Avoid Isar (v4 not production-ready, v3 stalled) | `op-sqlite` (SQLCipher and sqlite-vec support) |
| Health sync | `health` package covers HealthKit and Health Connect, with **meal or nutrition writes** | Separate libraries per platform; nutrition write support not confirmed |
| Barcode | `mobile_scanner` (ML Kit on Android, Apple Vision on iOS); ZXing options for F-Droid | VisionCamera plus ML Kit; ZXing needed for F-Droid |
| F-Droid | Documented Flutter build path (srclib); reproducible builds take extra work | Possible, but Expo and Play-dependent modules make it harder |
| UI consistency | Single rendering engine, pixel-consistent charts and custom UI | Native components, more platform drift |
| Contributor pool | Large; Flutter slightly ahead in the 2024 Stack Overflow survey | Larger JavaScript and TypeScript ecosystem overall |

### 9.2 Recommendation: **Flutter**

The main reasons:

- the most complete multi-runtime on-device vision package
- Drift for a solid, encrypted, local-first database
- a single `health` package that can write meals
- a proven path to F-Droid (OpenNutriTracker and Energize are both Flutter)
- consistent custom UI for charts and the review screen

**Mitigations:**

- Wrap on-device inference behind the interfaces in section 6.1, so `flutter_edge_ai` can be swapped for llama.cpp bindings or a thin platform channel to LiteRT-LM if the package stalls.
- Pin versions and watch upstream activity.

**When React Native would be better:** if the core contributors are mostly TypeScript developers, or schema-constrained on-device output (through `llama.rn` grammars) becomes the deciding factor.

## 10. Core packages and tooling

Version numbers are deliberately left out. Check pub.dev for the current versions, maintenance status and licences before adding a package. Packages not checked during this research are marked **[verify]**.

| Area | Package or tool | Purpose |
| - | - | - |
| State management | `flutter_riverpod` (plus `riverpod_generator`) **[verify]** | Testable dependency injection and state |
| Routing | `go_router` **[verify]** | Declarative navigation and deep links |
| Models | `freezed`, `json_serializable` **[verify]** | Immutable entities, JSON parsing for AI responses |
| Database | `drift`, plus SQLCipher libraries for encryption **[verify the SQLCipher package]** | Local encrypted SQLite, migrations, FTS5 |
| Secure storage | `flutter_secure_storage` | API keys and the database encryption key |
| Camera and import | `camera`, `image_picker` **[verify]** | Capture and gallery import |
| Image processing | `image` or `flutter_image_compress` **[verify]** | Resize, re-encode, strip EXIF |
| Barcode (all builds) | ZXing-based scanner such as `flutter_zxing` **[verify]** | Open-source scanning, compatible with AGPL-3.0 |
| On-device AI | `flutter_edge_ai` (formerly `flutter_gemma`); fallback `llama_cpp_dart` **[verify vision support]** | Gemma 4 and other on-device models |
| HTTP | `dio` **[verify]** | Provider clients, retries, cancellation |
| Health | `health` | HealthKit and Health Connect meal and weight sync |
| Charts | `fl_chart` **[verify]** | Calories, macros and weight trends |
| Localisation | `flutter_localizations`, `intl`, ARB files | English, Malayalam, Hindi, Tamil and more |
| Notifications | `flutter_local_notifications` | Reminders made on the phone, without a server, see 4.5 |
| App lock | `local_auth` **[verify]** | Optional biometric lock |
| Testing | `flutter_test`, `mocktail`, `integration_test`, golden tests | Unit, widget and end-to-end tests |
| Lints | `very_good_analysis` or `flutter_lints` | Consistent code style |
| CI/CD | GitHub Actions, fastlane | Build, test, sign, upload to TestFlight and Play internal testing |
| Release automation | release-please or similar **[verify]** | Changelogs and versioning |
| Food DB builder | Python 3 scripts in `tools/` | Reproducible database packs |
| Evaluation harness | Python plus a Dart CLI | Accuracy benchmarks (section 14) |

**Deliberately excluded from all builds:**

- Firebase (Analytics, Crashlytics, Firestore)
- Google Analytics and ad SDKs
- any third-party tracking

Crash reporting, if added at all, is opt-in and self-hostable.

## 11. Privacy and security model

### 11.1 Data flow summary

| Data | Default location | Leaves the device when |
| - | - | - |
| Meal logs, goals, weight | Encrypted SQLite on the device | When the user exports them. In Own key mode, confirmed meal numbers go to the chosen provider for a summary |
| Meal photos | App-private storage. Kept with the meal unless the user switches that off | When sent to a cloud AI provider the user selected, after EXIF stripping, and in a backup file when the user adds them |
| Voice recordings | Deleted after transcription | Only when sent to the chosen speech provider |
| API keys | Keychain or Keystore | Only to that provider's own endpoint |
| Pictures of foods | On the device | Small versions of all pictures are downloaded in one file from this repository, through jsDelivr or GitHub, so the host does not learn which one is needed. A large one is loaded when the user opens a food, which tells the host its picture. That does not happen while no AI provider is set up. With "Keep all pictures on this phone" every large one comes at once. One switch turns all of it off. Names of foods are never sent |
| Pictures the user chose for a food | Encrypted SQLite on the device | Only in a backup file |
| Barcode numbers and searches for packaged food | On the device | Sent to Open Food Facts: a barcode for its lookup, a word only after a tap on the search button (one switch turns both off) |
| Photos of nutrition tables and packet fronts | Read on the device. The table photo is deleted after the check; the front photo stays only as the picture of the food | Only when the user taps "Read with ..." for a table |
| Health data | HealthKit or Health Connect | Not sent to us; synced on the device only |

### 11.2 Consent and transparency

- **First cloud use per provider:** a consent sheet stating which provider will receive the photo or text, what its data terms say (with a link), and the cost or free-tier implications.
- **Sarvam notice:** its privacy policy and end user licence conflict on training use (section 6.6). Say so and point to the opt-out setting.
- **Gemini free-tier warning:** a specific note that free-tier inputs may be used to improve Google products and may be reviewed by humans. Recommend on-device or a paid key for sensitive use.
- **Request indicator:** on the review screen, for example "Analysed by Gemma on this device" or "Sent to Sarvam (your key)".
- **Privacy dashboard:** lists every provider used, request counts and a "delete all AI run history" button.

### 11.3 Security controls

- Encrypted database (SQLCipher), with the key in secure storage.
- No cleartext HTTP; certificate pinning is optional **[evaluate the maintenance cost]**.
- No secrets in the repo. CI uses GitHub encrypted secrets for signing.
- Signed releases, published checksums, and reproducible builds aimed for in the F-Droid flavour.
- Dependency scanning (Dependabot or Renovate) and an `osv-scanner` style check in CI **[verify tooling]**.
- A threat model document in the repo covering: a lost device, a malicious provider endpoint, prompt injection through images (the AI output is treated only as data and validated), and supply-chain risk.

### 11.4 Responsible design for a calorie app

Calorie tracking can be harmful for people with disordered eating. Include:

- a minimum calorie goal floor, and a warning on very aggressive deficits
- an optional "hide numbers" mode that focuses on food quality and habits
- neutral, non-shaming language (no red "failure" states)
- a clear disclaimer: not a medical device, and consult a professional

### 11.5 The backup file

One file moves everything to another phone. The user decides about two things: a passphrase, and the meal photos.

| | Open | Locked |
| - | - | - |
| Name | `calolens-<date>.zip` | `calolens-<date>.calolens` |
| Form | A normal ZIP | The same ZIP, encrypted |
| Who can read it | Anyone who has the file | Only someone who knows the passphrase |

- **Inside:** `diary.json` with meals, own and changed foods with their pictures, goals, weight, measures, workouts, favourites, settings and products found by barcode. With photos also `photos/2026-12-24 lunch.jpg` and so on, and `diary.json` says which photo belongs to which meal. API keys and the AI history are never inside.
- **The lock:** a magic line, one line of JSON with the key settings, then blocks of 64 KiB, each sealed with AES-256-GCM. The key comes from Argon2id. The number of a block and whether it is the last one are part of its nonce, so blocks cannot be swapped, repeated or cut off without notice. The header is authenticated with every block.
- **Large files** are written and read piece by piece, in an isolate beside the app. On Android the file is also handed over in pieces.
- **Restoring:** the photos are copied first, under new names. Then one database transaction changes the diary, or nothing does. The newer version of a meal or food wins. A meal gets its photo from the backup only when it has none here.
- **Older files:** backups from before 0.12.0 still restore. An older app says that it needs an update for a newer file.

## 12. Distribution: Play Store, App Store, F-Droid

### 12.1 Build flavours

| Flavour | Store | Differences |
| - | - | - |
| `play` | Google Play | ZXing scanner (section 13.1), Health Connect, on-device AI through LiteRT-LM |
| `ios` | App Store | Apple Vision barcode, HealthKit, on-device AI (LiteRT-LM iOS support is in preview **[verify]**; llama.cpp fallback) |
| `fdroid` | F-Droid | No ML Kit, no Google Play services, ZXing scanner; on-device AI only if the runtime meets F-Droid source rules **[verify]**; cloud AI options are likely to earn the "NonFreeNet" anti-feature label |

### 12.2 Apple App Store checklist

| Guideline | What we do |
| - | - |
| 1.4.1 (health accuracy) | Explain how estimates are made and their limits; show ranges and confidence; remind users to consult a doctor |
| 5.1.2(i) (third-party AI) | Clearly disclose which AI provider receives data, and get explicit permission (the consent sheet in 11.2) |
| 5.1.3 (health data) | Write only real user-confirmed data to HealthKit; no health data in iCloud |
| 3.1.1 (in-app purchase and unlocking) | **Risk:** one bring-your-own-key app was reportedly rejected for "API keys to unlock functionality". Mitigation: the full app (search, barcode, diary and on-device AI where supported) works with no key; keys are framed as "connect your own AI account", not unlocking features **[verify with App Review]** |
| Privacy nutrition label | On-device processing is not "collected"; disclose data sent to AI providers as the user directs |
| Payments | None. The app sells nothing. Give App Review a test key with little credit and clear steps |

### 12.3 Google Play checklist

- Complete the **Health apps declaration**.
- Include the disclaimer that the app is not a medical device and does not diagnose, treat, cure or prevent any medical condition.
- Declare the Health Connect data types; request only the minimum permissions; host the privacy policy as a web page (not a PDF).
- **Data safety form:** declare photo and text sharing with AI providers the user picks. Sharing the user starts and expects may be exempt **[verify]**.
- **AI-generated content policy:** add an in-app "report this result" button **[verify that it applies]**.
- Target the current Play target API level requirement **[verify for each release]**.

### 12.4 Age

The Gemini API terms say users must be 18+. Set the store age rating accordingly. Gate the cloud AI options behind an age confirmation, or default younger users to on-device and manual logging only **[verify the policy]**.

## 13. Open-source governance

### 13.1 Licence: AGPL-3.0

**Decided 25 December 2026:** the app is released under **AGPL-3.0**. Anyone may use and change it, but shared or hosted versions must also publish their code. This is not legal advice.

What this changes:

- **App stores.** App store terms can conflict with GPL-family licences. Add an explicit extra permission for app store distribution before accepting outside contributions, as wger does. Check the wording with a lawyer.
- **Closed-source libraries.** Google ML Kit is not open source. Use the ZXing-based barcode scanner in every build, or cover ML Kit in the extra permission.
- **Reuse.** GPL-3.0 and AGPL-3.0 code, such as OpenNutriTracker and Energize, can now be used if notices are kept. Code copied from others does not carry our app store permission, so prefer our own code or MIT and Apache code for anything shipped on iOS.
- **Models.** Apache-2.0 models remain usable. Keep their notices.

Data packs carry their own licences: USDA is CC0, OFF-derived packs are ODbL, and community recipes are CC0 or CC BY. Each pack's licence is listed in the app's "Data sources and licences" screen.

### 13.2 Contribution model

- Use a DCO (Developer Certificate of Origin) sign-off for simplicity. State that contributions are accepted under AGPL-3.0 plus the app store permission.
- Ship `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md`, issue and PR templates, and "good first issue" labels.
- **Contributions that aren't code are first-class:**
  - recipes and dishes in YAML
  - local-language aliases
  - household serving sizes
  - translations
  - prompt improvements, scored by the evaluation harness
- Translation platform: Weblate (hosted for free for open-source projects **[verify]**).
- Architecture decision records in `docs/adr/` for major choices.

### 13.3 Repository layout

```
/app                 Flutter app (features/, core/, l10n/)
/packages/ai_core    Pure Dart provider interfaces, schemas, router
/packages/food_core  Pure Dart nutrition math and matching
/prompts             Versioned prompt templates
/tools/food_db_builder
/tools/eval          Accuracy benchmark harness
/docs                ADRs, threat model, privacy policy, store notes
/.github/workflows   CI: lint, test, build flavours, eval on schedule
```

## 14. Evaluation and accuracy

### 14.1 Benchmark sets

- **Nutrition5k subset** (CC BY 4.0): weighed ground truth for calories and macros.
- **Community Indian meals set:** contributors photograph meals they have weighed, with consent and released under CC BY. Target a few hundred plates first.
- **Text logging set:** typed meal descriptions with expected parses.
- Consider referencing `foodvision-bench`, an open food-image model benchmark seen on GitHub **[verify scope and licence]**.

### 14.2 Metrics

- Item recall and precision: did the model find each dish?
- Calorie MAE (kcal) and MAPE per meal, with fat error reported separately because of the hidden-oil problem.
- Grounding accuracy: did the top match equal the correct database item?
- Latency, and cost per request, per provider.
- Calibration: do stated confidences match actual errors?

### 14.3 Process

- Run on a schedule and on pull requests that change prompts or matching logic (cloud providers use maintainers' own test keys, with a budget cap).
- Publish a public leaderboard in the docs: provider x model x prompt version.
- Never claim an accuracy percentage in the store listing unless the published benchmark supports it.

## 15. Staying server-free

There is no hosted AI proxy, sync service, account system or paid plan. Users pay their AI provider directly, or use the offline modes.

| What a server would provide | Replacement |
| - | - |
| Sync between devices | Backup file that the user exports and imports, see section 11.5 |
| Automatic iCloud backup | None on iPhone, because Apple does not allow personal health information in iCloud |
| Free cloud AI trial | Offline modes, plus any credit the provider gives the user |
| Instant prompt or model fixes | App updates; users can also choose another model |
| Accuracy data | Optional export of corrections that users choose to share |

Keep repository interfaces, UUIDs and `updated_at` fields, because backup merging needs them.

## 16. Roadmap

### 16.1 Sarvam Year-End Hackathon

This was the plan of 25 December. The app has grown beyond it since: see the [release notes](releases).

**What the organisers' pages say, checked on 25 December 2026:**

- It runs online from 25 to 30 December. No closing time is given.
- The matching track is **Hit the Gym**, for fitness and healthy habits.
- Entries are solo or teams of up to 4, and must use at least one Sarvam product.
- Registration is shown as closed. Aslah confirmed being registered.
- Judges decide 90% of the score. Leaderboard points decide 10%, from progress updates, Sarvam product use, a build streak, social posts and product feedback.
- Progress updates need a **public GitHub repository** and the registered email.
- Final submission details will be posted on Discord. No judging criteria were found.

**Pitch:** "Say it or snap it. Understand your Indian meal in your own language, with no company server in between."

**Demo scope (decided 25 December 2026):** an Android app in Flutter with photo logging, voice logging and offline Quick match. Photo and voice use the user's own Sarvam key.

1. Speak a meal in Malayalam or Hindi, or photograph a plate.
2. See the dishes, portion choices and oil question, with uncertain answers highlighted.
3. Confirm, then see calories, protein, carbs and fat.
4. Read or hear a short summary in the same language.
5. Turn on airplane mode, photograph a single dish, and pick it from the Quick match suggestions.

**Build plan**

| Day | Work | Done when |
| - | - | - |
| 25 Dec | Public repository with the AGPL-3.0 licence, app shell, Sarvam key screen. Ask on Discord about user-supplied keys and final submission | One Sarvam call works from a phone |
| 26 Dec | Database of about 60 common Indian dishes with katori and piece weights; voice and text logging. Separately, check that SigLIP 2 runs on the test phone | A spoken meal reaches the review screen |
| 27 Dec | Photo naming with Gemma 4, then Clef decisions | A photographed plate reaches the review screen |
| 28 Dec | Quick match on the same 60 dishes; diary and summary | A single dish is suggested in airplane mode |
| 29 Dec | Weigh and photograph about 20 meals, fix the worst failures, record a backup video. **No new features** | The whole flow works twice in a row |
| 30 Dec | Submit early, with README, results and limits | Submission is confirmed |

**Cut line:** if SigLIP 2 does not run on the test phone by the end of 26 December, or photo logging is unfinished on 28 December, ship offline search in place of Quick match. The Sarvam photo and voice flow comes first.

**How Quick match stays small:** the dish names are turned into vectors on a computer beforehand. The phone needs only the image half of SigLIP 2 (a published Android build is 185 MB) plus a small vector file. It suggests the top five dishes, and the user picks one and sets the portion.

**Leave out of the demo:** iOS, Local AI (the 2.6 GB vision LLM), barcode, health sync and database encryption. Say in the README that these are planned, and use no real personal health data in the demo build.

**Judges' key:** never put a key in the public repository or the APK. Ask the organisers how judges will test. A judge can enter their own Sarvam key, or try Quick match without one. The video covers everything.

**Dish data:** use USDA ingredients and our own recipes. Do not copy IFCT or INDB data without permission.

### 16.2 After the hackathon

| Phase | Scope |
| - | - |
| **1. Foundation** | Encrypted diary, full food database build, search, barcode, backup file, tests |
| **2. Provider choice** | OpenAI and Anthropic adapters, custom address, Gemini if its terms allow |
| **3. Accuracy** | About 100 weighed Indian meals; compare vision LLM alone against vision LLM plus decision model; set thresholds |
| **4. Offline** | Quick match for the full dish list, then the winning local model. **Public store launch waits for this phase**, so photo logging never depends on a key |
| **5. Later** | iOS built-in models, an Indian food model, Laya experiments, on-device portion checks |

## 17. Risks

| Risk | Impact | Mitigation |
| - | - | - |
| No tested accuracy on Indian meal photos for any chosen model | Wrong dishes or portions | Show uncertainty, ask the user, publish results from our own weighed meals |
| Sarvam may not allow user-supplied keys in third-party apps | First-choice provider unavailable | Ask before the deadline; other providers and Quick match remain |
| Sarvam changes hosted models or introductory prices | Photo mode breaks or costs more | Read the live model list, keep model names editable, show estimated cost |
| Provider data terms conflict with the privacy promise | Trust | Consent screen per provider, offline modes |
| Apple rejects the app over bring-your-own-key (3.1.1) | iOS launch delay | App fully works without keys; pre-submission notes to App Review; fallback to on-device and manual only on iOS |
| `flutter_edge_ai` maintenance (single maintainer, just renamed) | On-device AI breakage | Abstraction layer, pinned versions, llama.cpp fallback, readiness to fork |
| On-device model too heavy for mid and low-end phones | Poor experience | Optional downloads, Quick match, cloud with consent, manual paths |
| IFCT or INDB licensing unclear | Indian data gaps | Request NIN and author permission early; community recipe pack fallback |
| Systematic under-estimation (hidden fats) | User trust, health outcomes | Hidden-calorie prompts, ranges, database grounding, published evaluations |
| ODbL share-alike spreading into other data | Licence compliance | Keep OFF data in separate tables and packs |
| Health and medical claims | Store rejection, liability | Disclaimers, no diagnostic features, accuracy method explained |
| Harm to users with disordered eating | User wellbeing | Goal floors, hide-numbers mode, neutral language |

## 18. Open questions

**Needed for the hackathon**

1. Does Sarvam allow an app to use keys supplied by its users?
2. What must be submitted on 30 December, and by what time?
3. Which Android phone will be used for the demo?

**Needed before public launch**

4. Final name and trademark check.
5. Publisher of record: Supe AI, Marloa or a separate entity?
6. Who contacts ICMR-NIN (IFCT 2017) and the INDB authors about licensing?
7. Minimum operating system versions and memory for on-device AI.
8. Do OpenAI, Anthropic and Google allow user-supplied keys in a consumer app?

## 19. Sources

Sources were checked on 9 October 2026. Third-party figures are reported as published and have not been independently audited.

**Competitors and market**

- Cal AI website: https://www.calai.app/
- Cal AI on the App Store: https://apps.apple.com/us/app/cal-ai-calorie-tracker/id6480417616
- TechCrunch on Cal AI (Mar 2025): https://techcrunch.com/?p=2979629
- TechCrunch on the MyFitnessPal acquisition of Cal AI: https://techcrunch.com/?p=3098039
- Athletech News on the acquisition: https://athletechnews.com/myfitnesspal-cal-ai-acquisition
- SC World on the alleged Cal AI breach: https://www.scworld.com/brief/over-3m-allegedly-impacted-by-cal-ai-app-breach
- TechCrunch on Apple's action against Cal AI: https://techcrunch.com/2026/04/21/apples-cal-ai-crackdown-signals-its-still-policing-the-app-store/
- Cal AI pricing (third party): https://www.eesel.ai/blog/cal-ai-pricing
- MacroFactor AI logging: https://macrofactor.com/ai-food-logging/
- Cronometer updates: https://cronometer.com/blog/cronometer-updates-whats-new-improved
- SnapCalorie (TechCrunch): https://techcrunch.com/?p=2561037
- Healthify and OpenAI: https://openai.com/index/healthify
- HealthifyMe Indian food recognition (TechCrunch): https://techcrunch.com/2023/09/21/khosla-backed-healtifyme-introduces-ai-powered-image-recognition-for-indian-food/
- Ladder nutrition launch (TechCrunch): https://techcrunch.com/2025/10/27/workout-app-ladder-launches-nutrition-tracking-experience
- Lifesum multimodal tracker: https://lifesum.com/page/lifesum-transforms-meal-tracking-with-world-first-ai-powered-multimodal-tracker
- Lose It! AI logging: https://www.accessnewswire.com/newsroom/en/publishing-and-media/lose-it-finds-ai-powered-logging-boosts-weight-loss-success-and-greater-nutrit-1015267

**Accuracy research**

- NIH study coverage (ScienceDaily): https://sciencedaily.com/releases/2026/07/260726015237.htm
- Nutrition5k paper (CVPR 2021): https://openaccess.thecvf.com/content/CVPR2021/papers/Thames_Nutrition5k_Towards_Automatic_Nutritional_Understanding_of_Generic_Food_CVPR_2021_paper.pdf
- Rodríguez-Jiménez et al., Nutrients 2025: https://www.mdpi.com/2072-6643/17/22/3613
- Fridolfsson et al. 2025: https://www.ncbi.nlm.nih.gov/pmc/articles/PMC12513282/
- O'Hara et al. 2024: https://www.cambridge.org/core/journals/proceedings-of-the-nutrition-society/article/using-artificial-intelligence-to-estimate-the-nutritional-content-of-meal-photos-an-evaluation-of-chatgpt4/13884EF11C5B86381C09748533D2E5B3
- Coburn et al. (ACETADA): https://arxiv.org/abs/2507.07048
- Lo et al.: https://arxiv.org/abs/2312.08592

**Open-source apps, data and models**

- OpenNutriTracker: https://github.com/simonoppowa/OpenNutriTracker
- Waistline: https://github.com/davidhealey/waistline
- Energize on F-Droid: https://f-droid.org/en/packages/com.flasskamp.energize
- Fud AI: https://github.com/apoorvdarshan/fud-ai
- wger Flutter app: https://github.com/wger-project/flutter
- Open Food Facts licence: https://openfoodfacts.github.io/documentation/docs/Product-Opener/api/tutorials/license-be-on-the-legal-side/
- Open Food Facts API: https://openfoodfacts.github.io/openfoodfacts-server/api/
- Open Food Facts data dumps: https://world.openfoodfacts.org/data
- USDA FoodData Central API guide: https://fdc.nal.usda.gov/api-guide
- IFCT 2017 PDF (NIN): https://nin.res.in/ebooks/IFCT2017.pdf
- INDB paper: https://pmc.ncbi.nlm.nih.gov/articles/PMC11277795
- INDB repository: https://github.com/lindsayjaacks/Indian-Nutrient-Databank-INDB-
- CoFID: https://www.gov.uk/government/publications/composition-of-foods-integrated-dataset-cofid
- Nutrition5k dataset: https://github.com/google-research-datasets/Nutrition5k
- Food-101: https://data.vision.ee.ethz.ch/cvl/datasets_extra/food-101/
- Khana dataset: https://arxiv.org/abs/2509.06006v1
- Gemma docs: https://ai.google.dev/gemma/docs/core
- Gemma 3n docs: https://ai.google.dev/gemma/docs/3n
- LiteRT-LM overview: https://developers.google.com/edge/litert-lm/overview
- MediaPipe LLM Inference (maintenance notice): https://developers.google.com/edge/mediapipe/solutions/genai/llm_inference
- Google AI Edge Gallery: https://github.com/google-ai-edge/gallery
- Qwen3-VL-2B: https://huggingface.co/Qwen/Qwen3-VL-2B-Instruct
- SmolVLM2: https://huggingface.co/HuggingFaceTB/SmolVLM2-2.2B-Instruct
- llama.cpp multimodal docs: https://github.com/ggml-org/llama.cpp/blob/master/docs/multimodal.md
- SAM 2: https://github.com/facebookresearch/sam2
- Depth Anything V2: https://github.com/DepthAnything/Depth-Anything-V2
- Ultralytics: https://github.com/ultralytics/ultralytics

**Stack, providers and policy**

- flutter_gemma (deprecation notice): https://pub.dev/packages/flutter_gemma
- flutter_edge_ai: https://pub.dev/packages/flutter_edge_ai
- llama_cpp_dart: https://pub.dev/packages/llama_cpp_dart
- llama.rn: https://github.com/mybigday/llama.rn
- react-native-executorch: https://github.com/software-mansion/react-native-executorch
- Drift: https://pub.dev/packages/drift
- Isar: https://github.com/isar/isar
- mobile_scanner: https://pub.dev/packages/mobile_scanner
- health: https://pub.dev/packages/health
- flutter_secure_storage: https://pub.dev/packages/flutter_secure_storage
- F-Droid Inclusion Policy: https://f-droid.org/docs/Inclusion_Policy/
- F-Droid Anti-Features: https://f-droid.org/docs/Anti-Features/
- Gemini API pricing: https://ai.google.dev/gemini-api/docs/pricing
- Gemini API terms: https://ai.google.dev/gemini-api/terms
- Gemini OpenAI compatibility: https://ai.google.dev/gemini-api/docs/openai
- Gemini structured output: https://ai.google.dev/gemini-api/docs/structured-output
- OpenRouter limits: https://openrouter.ai/docs/api/reference/limits
- Groq vision: https://console.groq.com/docs/vision
- Groq rate limits: https://console.groq.com/docs/rate-limits
- Anthropic structured outputs: https://platform.claude.com/docs/en/build-with-claude/structured-outputs
- Anthropic OpenAI SDK compatibility: https://platform.claude.com/docs/en/api/openai-sdk
- Apple App Store Review Guidelines: https://developer.apple.com/app-store/review/guidelines/
- Apple App Privacy details: https://developer.apple.com/app-store/app-privacy-details/
- Apple developer forum thread on bring-your-own-key rejection: https://developer.apple.com/forums/thread/763884
- Google Play Health content policy: https://support.google.com/googleplay/android-developer/answer/16679511
- Google Play AI-generated content policy: https://support.google.com/googleplay/android-developer/answer/13985936
- Google Play Data safety: https://support.google.com/googleplay/android-developer/answer/10787469
- Health Connect get started: https://developer.android.com/health-and-fitness/health-connect/get-started

**Sarvam, decision models and the hackathon (checked 25 December 2026)**

- Hackathon event page: https://luma.com/b6qvpfh5
- Hackathon rules overview: https://www.sarvam.ai/year-end-hackathon
- Track list (community article): https://dev.to/justsamridhi/9-tracks-endless-possibilities-what-should-i-build-at-the-sarvam-year-end-hackathon-2026-5326
- Sarvam model list: https://docs.sarvam.ai/api/getting-started/models.md
- Sarvam pricing: https://docs.sarvam.ai/api/getting-started/pricing.md
- Sarvam image input: https://docs.sarvam.ai/api-reference/chat/chat-completions-v2.md
- Clef on Sarvam: https://docs.sarvam.ai/api/token-factory/models/clef.md
- Clef specifications (third party): https://systemonemodels.org/models/clef/
- Sarvam Prism (news report): https://analyticsindiamag.com/ai-news/sarvam-ai-launches-prism-a-jev-like-decision-model-built-on-sarvam-105b
- Sarvam licence: https://www.sarvam.ai/eula
- Sarvam privacy policy: https://www.sarvam.ai/privacy-policy
- Gemini Decisions API: https://blog.google/innovation-and-ai/technology/developers-tools/gemini-decisions-api/
- Gemini API terms: https://ai.google.dev/gemini-api/terms
- Laya model card: https://huggingface.co/convaiinnovations/laya
- Laya ONNX build: https://github.com/receptron/laya
- Open-source food photo benchmark: https://pmc.ncbi.nlm.nih.gov/articles/PMC13764829
- SigLIP 2 Indian dish test (community): https://github.com/Rahulreddy2004/Food-tracker-AI/pull/2
- SigLIP 2 model card: https://huggingface.co/google/siglip2-base-patch16-224
- Small Qwen3.5 models (third party): https://letsdatascience.com/blog/a-9b-model-on-your-phone-just-beat-a-120b-cloud-model
- SigLIP 2 for Android: https://huggingface.co/litert-community/SigLIP2-base-patch16-224
