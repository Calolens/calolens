# CaloLens

**Say your meal in your own language. Several AI models, a food database and plain code turn it into numbers you can check.** CaloLens is a free, open-source calorie and macro tracker for Android, made for Indian meals and for people who train. Powered by [Sarvam AI](https://www.sarvam.ai).

[![Latest release](https://img.shields.io/github/v/release/Calolens/calolens?label=release)](../../releases/latest)
[![Tests](https://github.com/Calolens/calolens/actions/workflows/ci.yml/badge.svg?branch=main)](../../actions/workflows/ci.yml)
[![Licence: AGPL-3.0](https://img.shields.io/github/license/Calolens/calolens?label=licence)](LICENSE)

**[Watch the demo video](https://drive.google.com/file/d/1tsVm6ltoKg2TfUD2A601Hl6gduXKa3lY/view?usp=drive_link)** · **[Download the newest APK](../../releases/latest)** · [Website](https://calolens.github.io) · [How it works](#not-a-wrapper) · [What it cannot do yet](#limits-of-this-version)

<p align="center">
  <img src="docs/images/demo.gif" width="300" alt="The app opens with today's calories. The camera opens at once and takes a photo of a masala dosa, the foods in it are found, the portion is confirmed with one tap, and the meal is saved with a short summary in Hindi.">
</p>
<p align="center"><sub>From a photo to a saved meal, with a summary in Hindi. The picture in the camera is an example, and the waiting time for the AI is shortened.</sub></p>

## The problem, and our answer

Counting calories sounds simple until lunch is Indian. Nobody eats in grams: it is two idlis, a katori of sambar and half a ladle of chutney. The oil in the pan is on no photo. And a chatbot that is asked "how many calories?" answers with a guess that nobody can check.

CaloLens splits the question into small ones and gives each to the part that is best at it. AI hears, names and picks. A food database supplies the numbers. Plain code does the sums and shows a range. You have the last word.

## Built for "Hit the Gym"

This is our entry for the track **Hit the Gym** of the Sarvam Year-End Hackathon. A training plan tells you what to lift. It rarely helps with the other half: eating enough protein and the right amount of energy, from the food you really eat. CaloLens puts both into one app.

| | What the app does |
| - | - |
| **Set a goal** | Lose fat, build muscle or both. Calories, protein, carbs and fat follow [published formulas and studies](docs/goals-and-training.md), not from an AI, and you can edit each one |
| **Eat for it** | Every logged meal fills your protein, carbs and fat for the day |
| **Train** | Ready plans for the gym or at home, 74 exercises with a moving figure and the working muscles in colour, sets, weights, and a rest that counts down |
| **See if it works** | Trends for food, weight and training. With enough entries, a check-in every two weeks compares them with your goal. It suggests a change, and you decide |
| **Understand it** | Ten short guides, from protein in Indian food to sleep, each with its studies |

## Not a wrapper

A wrapper sends one prompt to one model and shows what comes back. CaloLens is **multi-model orchestration**: seven AI jobs and five models, called in a fixed order by an engine on your phone. Each model gets one small job, and code checks what comes back.

<p align="center">
  <img src="docs/images/system.png" width="720" alt="You give a voice note, photo, packet or words. Your phone leads: the engine, 15,772 foods, plain code, PP-OCRv6 tiny, SigLIP 2, ZXing, fixed rules, a text check and the encrypted diary. It asks Sarvam's API for one small job at a time: Saaras v4 hears, Prism picks, Bulbul v4 Flash speaks, Gemma 4 by Google names foods, and Clef by Cloudflare picks from photos.">
</p>

### Seven jobs, one Sarvam key

| Job | Model | Made by | If it fails or is missing |
| - | - | - | - |
| Hear a spoken meal | **Saaras v4** | **Sarvam** | You type the meal |
| Name the foods in words | Gemma 4 31B | Google | [Rules on the phone](packages/food_core/lib/src/text_parser.dart) read simple meals |
| Name the foods in a photo | Gemma 4 31B | Google | Search, or Quick match on the phone |
| Pick the food and oil from words | **Prism** | **Sarvam** | Fixed rules, and the app asks what is unclear |
| Pick the food, amount and oil from a photo | Clef | Cloudflare | Fixed rules, and the app asks what is unclear |
| Write the summary, in 11 languages | Gemma 4 31B | Google | Your numbers stay, and a fixed sentence can be read aloud |
| Read it aloud | **Bulbul v4 Flash** | **Sarvam** | You read it |

All seven run through Sarvam's API with one key. We name the makers, because three of the seven jobs run on Sarvam's own models and four on open models that Sarvam hosts. These are the defaults, chosen after [our own checks](docs/model-checks.md). The **Engine** page in Settings changes the model of any job.

**Why Sarvam?** The app starts with speech in Indian languages, mixed with English, and ends with speech again. Saaras covers 22 Indian languages and English. Prism answers fixed questions with a probability for each option, so the app knows when to ask you. Bulbul reads the result to people who would rather listen.

### One breakfast, step by step

These are real answers from one spoken meal: *"Two idlis, one katori of sambar, and a filter coffee with sugar."* Four models take part, and between them stands code.

<p align="center">
  <img src="docs/images/spoken-meal.png" width="720" alt="Nine steps. Saaras hears the Hindi sentence. Gemma 4 names idli, sambar and filter coffee with sugar, without calories. The phone searches 15,772 foods. Prism picks filter coffee with sugar at 95 percent. Plain code counts 289 kcal, likely 220 to 360. You check. Gemma 4 writes a Hindi summary. Code checks its numbers and script. Bulbul reads it aloud.">
</p>

### AI that runs on your phone

<p align="center">
  <img src="docs/images/on-the-phone.png" width="720" alt="PP-OCRv6 tiny by PaddlePaddle finds the lines of a nutrition table with 1.0 MB and reads them with two copies of 1.2 MB, then our code sorts rows, columns and units. SigLIP 2 by Google, 185 MB and optional, compares a photo with 113 foods. ZXing reads barcodes and rules read typed meals, both without AI.">
</p>

| On the phone | What we measured |
| - | - |
| **PP-OCRv6 tiny** and our label code | On 45 labels it had never seen, 89.3% of 262 values were right and 2.3% were wrong without a mark |
| **SigLIP 2**, Quick match | On 72 clear web photos, the right dish came first 69 times. On a computer, not yet on a phone |

Photos, tables and numbers stay on the phone in both cases. We converted the text model for phones, cut it to the characters that packets use, and gave it a half-width copy for short lines. [How we measured](docs/model-checks.md).

### The rules behind it

- **No calories from the naming models.** They name foods and amounts. Nutrients come from the food table or the packet. Only for a food that is in no table can you ask the AI for an estimate, and it is labelled as one.
- **80% is the line.** A decision model gives a probability for each option. [Below 0.8](app/lib/features/log/analyser.dart) it puts the question to you. In spoken and typed meals there are two exceptions: a food you named exactly is taken, and unclear oil counts as the usual amount for that dish.
- **AI text is checked by code.** A summary with a number that is not yours, or in the wrong script, [is thrown away](packages/ai_core/lib/src/summary_guard.dart).
- **A range, not a false exact number.** It is narrow for food you weighed and wide for a photo. The widths are our assumptions so far, not measured errors.
- **Something always works.** Without AI, without a key and without internet you can still search, type, scan a table and log.
- **No server of ours.** The phone calls the provider with your own key, which stays in the phone's secure storage. The diary is encrypted, meal photos lie in the app's own storage. See the [threat model](docs/threat-model.md).
- **Models can be exchanged.** Each provider sits behind [the same small interfaces](packages/ai_core/lib/src/provider.dart), so the rest of the app doesn't change with it.
- **Built to be repeated.** The food table is [built from sources](tools/food_db_builder) by a script, the [prompts](prompts) are versioned files, and more than 600 tests run in CI, with a signed build for each release.

The whole story is in the [system design](docs/system-design.md).

## A look inside

<table>
  <tr>
    <th width="25%">Diary</th>
    <th width="25%">Check your meal</th>
    <th width="25%">Scan a packet</th>
    <th width="25%">Food database</th>
  </tr>
  <tr>
    <td><img src="docs/images/diary.png" width="200" alt="The day so far: 900 calories eaten as the largest number, a goal bar, and protein, carbs and fat"></td>
    <td><img src="docs/images/check.png" width="200" alt="The foods found in a photo of a masala dosa, with a question about the portion"></td>
    <td><img src="docs/images/scan.png" width="200" alt="A photo of a nutrition table above the numbers read from it"></td>
    <td><img src="docs/images/foods.png" width="200" alt="A list of 15,772 foods with pictures, calories, protein, carbs and fat, and filters"></td>
  </tr>
  <tr>
    <th width="25%">Workouts</th>
    <th width="25%">Your goal</th>
    <th width="25%">Trends</th>
    <th width="25%">22 Indian languages</th>
  </tr>
  <tr>
    <td><img src="docs/images/exercise.png" width="200" alt="A drawn figure doing a barbell squat, with the working muscles in colour and tips below"></td>
    <td><img src="docs/images/goal.png" width="200" alt="A daily goal of 1,890 calories with protein, carbs and fat, worked out from age, height and weight"></td>
    <td><img src="docs/images/trends.png" width="200" alt="Bars for the calories of each day this week against the goal, and an average day"></td>
    <td><img src="docs/images/hindi.png" width="200" alt="The diary in Hindi, with breakfast and lunch"></td>
  </tr>
</table>

<sub>Drawn from the code of version 0.11.0 with example meals, the moving picture at the top from 0.16.0, and the pictures below from 0.13.0 to 0.15.0. The packet is made up.</sub>

## What it does

**Log a meal**

- **Say it, type it or take a photo.** The microphone and the camera start by themselves. The app asks about what a photo cannot show, such as the oil.
- **Scan a packet.** One camera for the barcode and the printed nutrition table. Rows light up as they are read, without internet.
- **One tap for the usual.** Log yesterday's breakfast again, or hold the Log button, slide to a food and let go.
- **From outside the app.** Hold the app icon, or share a photo from your gallery with CaloLens.

<p align="center">
  <img src="docs/images/faster.png" width="620" alt="Three pages: the choices above the Log button with two usual foods and four ways to log, the switches for the reminders, and a workout with a rest that counts down">
</p>

**Know your food**

- **15,772 foods on the phone.** 76 Indian recipes of our own with measures such as katori and piece, more than 100 other Indian dishes in the UK data, and about 13,000 foods from USDA FoodData Central. Almost all have a picture.
- **Change anything.** Correct a number, name or picture, add your own foods and recipes, and choose which sources the search uses.

**Made for ordinary people**

- **A start you play.** Three dots ask one question on each page and act out the answer. New to calories? Four short pages explain them. You leave with a goal, a plan if you want one, your language and your units.

<p align="center">
  <img src="docs/images/start.png" width="800" alt="Four pages of the onboarding: a seesaw with a spoon of oil and three katoris of rasam at the same height, foods on a first plate with their calories, three dots stacked as high as the chosen height, and the daily goal with the dots grown into protein, carbs and fat">
</p>

- **English and 22 Indian languages**, those of the Eighth Schedule of the Constitution. Metric or US units.
- **Few taps and plain words.** Every control has a label for screen readers, texts grow with the phone's setting, and touch feedback says what happened. The rules are in our [design system](DESIGN.md).
- **Kind.** No streaks to lose, and no reminder that says you ate too much.
- **Reminders only if you want them.** All are off at first.

**Yours alone**

- **Private.** No account, no ads and no tracking. Meal photos stay on the phone.
- **Your backup, your choice.** One file, locked with a passphrase or as a normal ZIP, with your meal photos if you like.
- **Open source.** The code, the recipes, the prompts and the test results are all here, under the AGPL-3.0.

CaloLens gives estimates. It is not a medical device and does not replace advice from a professional.

## Your key, your provider

AI is optional. You use your own key, and the provider bills you directly. Sarvam AI is suggested because one key does all seven jobs. Several providers can work together.

| Provider | Photo | Text | Voice | Read aloud |
| - | - | - | - | - |
| **Sarvam AI** (suggested) | Yes | Yes | Yes | Yes |
| Google (Gemini API) | Yes | Yes | Yes | Yes |
| OpenAI | Yes | Yes | Yes | No |
| Anthropic | Yes | Yes | No | No |
| Your own OpenAI-compatible address (HTTPS) | Depends on the model | Yes | With a speech model | No |

Before the first use, the app shows what is sent. Photos are made smaller and lose their location first. The privacy screen lists each call, and for Sarvam an estimated cost.

### What Sarvam AI costs

**About ₹0.40 a day for four photo meals, so ₹100 of credit lasts about eight months.** Search, packets, Quick match and "Same as yesterday" cost nothing, because they do not use Sarvam.

| Four meals a day | A day | ₹100 of credit lasts |
| - | - | - |
| All typed | ₹0.23 | About 63 weeks |
| All photos | ₹0.42 | About 34 weeks |
| Two spoken, two photos | ₹0.49 | About 29 weeks |
| All spoken | ₹0.55 | About 26 weeks |
| Two spoken, two photos, and every summary read aloud | ₹1.77 | About 8 weeks |

Before tax, from [16 example meals](docs/model-checks.md#what-a-meal-costs) and Sarvam's [prices](https://docs.sarvam.ai/api-reference-docs/pricing) of 29 December 2026. Large plates and long sentences cost more. Sarvam's price page says that each verified new user gets ₹100 of free credit.

**Beside other apps:** a year of four photo meals a day comes to about ₹150 for the AI, and CaloLens itself is free.

| App | Listed price for a year | Where |
| - | - | - |
| **CaloLens** with Sarvam AI | **About ₹150**, for what you use | Worked out from the table above, before tax |
| Cal AI | ₹2,999 | [App Store in India](https://apps.apple.com/in/app/cal-ai-calorie-tracker/id6480417616). It names no period; a [review](https://asoitis.com/case-studies/cal-ai) saw it as the yearly plan |
| MyFitnessPal Premium | ₹3,099 and ₹6,700 | [App Store in India](https://apps.apple.com/in/app/myfitnesspal-calorie-counter/id341232718) |
| Noom | $209 | [Its price page](https://www.noom.com/support/faqs/subscription-and-billing/2025/10/noom-plan-pricing-and-what-to-expect/), in dollars |
| Cronometer Gold | $59.99 | [Its price page](https://cronometer.com/gold/), in dollars |

Read on 29 December 2026. Offers vary, and the apps are not the same: the others need no key of your own and also run on an iPhone, and some have much larger food tables. MyFitnessPal, Noom and Cronometer have free versions too. Healthify lists plans from ₹499 to ₹4,199 without a period, so it is not in the table.

Only the Sarvam connection was tested with a real key. The others are tested against their documented formats.

**About Google:** its [terms](https://ai.google.dev/gemini-api/terms) say that the Gemini API is for professional or business purposes, not for consumer use. With a free key, Google may use what you send to improve its products, and people may read it. The app says so before you agree.

## Install

Download the APK from [the latest release](../../releases/latest). `arm64` suits almost all phones from recent years. Take `universal` if it does not install. Android asks you to allow installs from your browser or file manager. Android 8.0 or later is needed.

**Updating:** from v0.2.1 on, install the new APK over the old one. Your diary and settings stay. v0.1.0 and v0.2.0 had temporary signing keys, so they need this once: save a backup in Settings, uninstall, install the new version and restore the backup.

## Limits of this version

- **Recipes are drafts.** They are calculated from ingredients, not weighed by us. Oil and portion size change the result a lot, which is why the app asks about them and shows a range.
- **Accuracy is not measured yet.** We make no accuracy claim. Small checks are in [docs/model-checks.md](docs/model-checks.md).
- **Nutrition tables are read in English only**, and digits can be misread. In a test with 45 new labels, 89% of the values were right and 2% were wrong without a mark. That was with product photos on a computer, not with a phone in a shop.
- **Goals are estimates.** They follow published formulas and studies. No doctor or dietitian has checked them for this app. No trainer has checked the exercise drawings and tips.
- Tested on Android 11, 12 and 14 emulators, on Android 11 with real Sarvam calls. Reminders were tried on 12 and 14. Hindi, Urdu, Kashmiri, Manipuri and Santali were opened on Android 11, the other languages only in drawn pages on a computer. The angle hint of the camera and the moment when the microphone stops were set on a computer and still need testing on real phones.
- **Quick match has not been seen working on a phone.** It gives answers on a computer with the same code and model. On our slow software emulator the model started but did not finish within ten minutes, so its speed on a real phone is unknown.
- **The translations were written by AI** and checked by a second AI, not yet by native speakers. Bodo, Dogri, Kashmiri, Konkani, Maithili, Manipuri, Sanskrit, Santali and Sindhi are marked Beta, because they probably have more mistakes. Please [report](../../issues/new) what reads wrong. The USDA foods, UK foods and packaged products keep the names they came with.
- Built to run on iOS too, but not yet built or tested there.
- **Reminders depend on the phone.** Android may wait up to an hour while the phone lies unused, and some makers hold reminders back to save battery. The Notifications page has a test button and says what to do. We have not tried this on a real phone over several days.
- Not included yet: app lock, health app sync.

## Build

You need Flutter 3.50.4, JDK 21 and the Android SDK (platform 36).

```sh
flutter pub get
cd app && flutter run
```

See [CONTRIBUTING](CONTRIBUTING.md) for the checks and the code layout, [docs/releasing.md](docs/releasing.md) for signed builds, and [SECURITY](SECURITY.md) to report a problem.

## Documents

[System design](docs/system-design.md) · [Design system](DESIGN.md) · [Model checks](docs/model-checks.md) · [Goals and training](docs/goals-and-training.md) · [Threat model](docs/threat-model.md) · [Implementation plan](docs/implementation-plan.md)

## Licences and sources

The code is under [AGPL-3.0](LICENSE). Data and models have their own terms:

- USDA FoodData Central: public domain (CC0 1.0)
- UK food data: [Composition of foods integrated dataset (CoFID) 2021](https://www.gov.uk/government/publications/composition-of-foods-integrated-dataset-cofid). Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)
- Our recipes: CC0 1.0
- [Space Grotesk](https://github.com/floriankarsten/space-grotesk) typeface: SIL Open Font License 1.1
- Names of days and months: Flutter and [Unicode CLDR](https://cldr.unicode.org), Unicode License v3
- Icons from [Phosphor Icons](https://phosphoricons.com): MIT licence. Four food icons from [Lucide](https://lucide.dev): ISC licence
- The logos of Sarvam AI, Google, OpenAI and Anthropic belong to their owners. In the app and in the drawings above they only show whose model does a job, and do not mean that these companies made or endorse CaloLens. The drawing for Google is from Phosphor Icons. The last two come from [Lobe Icons](https://github.com/lobehub/lobe-icons): MIT licence
- Pictures of foods: volunteers of [Wikimedia Commons](https://commons.wikimedia.org), each under its own free licence. [All names, licences and links](pictures/catalog.json). Made smaller, and some are cut
- Packaged foods: [Open Food Facts](https://world.openfoodfacts.org), Open Database License. Fetched when you scan a barcode or tap to search, and kept apart from the other data
- [PP-OCRv6 tiny](https://huggingface.co/PaddlePaddle/PP-OCRv6_tiny_rec_onnx) by PaddlePaddle for reading nutrition tables: Apache 2.0. Converted for phones and cut to the characters on packets with `tools/text_reader/convert.py`
- SigLIP 2 by Google for Quick match: Apache 2.0, downloaded only if you ask for it
- Meal photos in the pictures above: [indian-foods-dataset](https://huggingface.co/datasets/bharat-raghunathan/indian-foods-dataset), listed as CC0
