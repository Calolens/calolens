# CaloLens

**A free, open-source calorie and macro tracker for Android, made for Indian meals.** Say it, type it, take a photo or scan a packet. Check the result, and save it to a diary that stays on your phone.

[![Latest release](https://img.shields.io/github/v/release/Calolens/calolens?include_prereleases&label=release)](../../releases)
[![Tests](https://github.com/Calolens/calolens/actions/workflows/ci.yml/badge.svg?branch=main)](../../actions/workflows/ci.yml)
[![Licence: AGPL-3.0](https://img.shields.io/github/license/Calolens/calolens?label=licence)](LICENSE)

**[Website](https://calolens.github.io)** · **[Download the newest APK](../../releases)** · [How to install](#install) · [What it cannot do yet](#limits-of-this-version)

<p align="center">
  <img src="docs/images/demo.gif" width="300" alt="The app opens with today's calories. The camera opens at once and takes a photo of a masala dosa, the foods in it are found, the portion is confirmed with one tap, and the meal is saved with a short summary in Hindi.">
</p>
<p align="center"><sub>From a photo to a saved meal, with a summary in Hindi. The picture in the camera is an example, and the waiting time for the AI is shortened.</sub></p>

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

<sub>Drawn from the code of version 0.11.0 with example meals, the moving picture from 0.16.0, and the onboarding below from 0.13.0 and 0.15.0. The packet is made up.</sub>

There is also a [30-second video](https://drive.google.com/file/d/1n0bX-LN_Wx_ebuKsZeXy0a2TFIJTl2rB/view?usp=sharing). It shows version 0.5.0, before scanning, workouts and the food database.

## What it does

**Start by playing**

- **An onboarding you play.** Three dots ask one question on each page and act it out. **New to calories?** Say so, and four short pages explain them, with a seesaw you can load with food. Then you practise logging a meal once, without saving anything. In a few minutes you have a goal, a workout plan if you want one, your language and your units. You can try a first meal, skip everything with one tap, and play it again from Settings.

<p align="center">
  <img src="docs/images/start.png" width="800" alt="Four pages of the onboarding: a seesaw with a spoon of oil and three katoris of rasam at the same height, foods on a first plate with their calories, three dots stacked as high as the chosen height, and the daily goal with the dots grown into protein, carbs and fat">
</p>

**Log a meal**

- **Photo, voice or text.** Name the meal in many Indian languages, or take a photo. The camera and the microphone start as soon as you choose them: one tap takes the photo, and the app stops listening when you stop talking. The app asks about what a photo cannot show, such as the portion or the oil.
- **Hold Log and slide.** The four ways to log and the two foods you eat most at this time of day rise above the button. Slide to one and let go.
- **Same as yesterday.** While the meal of this time of day is empty, one tap logs what you ate yesterday.
- **From outside the app.** Hold the app icon for photo, speaking and scanning, or share a photo from your gallery with CaloLens.
- **Scan a packet.** One camera for the barcode and the printed nutrition table. The table is read on the phone, without internet. Each row lights up once it was read, and you compare the numbers with the photo before you save the food as your own.
- **Numbers come from data, not from AI.** AI names the food. A food database and plain code calculate the nutrients as a range, and you confirm them.

**Know your food**

- **Indian dishes built in.** 76 recipes of our own, with names in several languages and measures such as katori and piece, plus about 13,000 foods from USDA FoodData Central and 2,600 from the UK, among them more than 100 other Indian dishes. Almost all have a picture.
- **Your food database.** Look through every food, filter the list, correct any number, name or picture, add your own foods, and choose which sources the search uses.

**Reach your goal**

- **Goal calculator.** For losing fat, building muscle or both, with protein, carbs and fat you can edit. [How the numbers are worked out](docs/goals-and-training.md).
- **Workout log.** Ready plans for the gym or at home, a moving figure with tips for each of the 74 exercises, and a rest that counts down between sets.
- **Trends and check-ins.** See your week, your weight and your training. Every two weeks the app says whether your goal works.
- **Reminders, if you want them.** For meals that are not logged yet, workout days, the end of a rest, your weight, the check-in and a backup. All are off at first, each has its own switch and time, and none shows what you ate or weigh.
- **Ten short guides** on protein from Indian food, calories, training, sleep and more, each with its studies. One icon at the top switches them between English and Hindi, whatever language the app is in.

<p align="center">
  <img src="docs/images/faster.png" width="620" alt="Three pages: the choices above the Log button with two usual foods and four ways to log, the switches for the reminders, and a workout with a rest that counts down">
</p>

**Yours alone**

- **Your own language.** The app is in English and the 22 languages of the Eighth Schedule of the Indian Constitution. Summaries come in 11 of them, English included, and can be read aloud.
- **Your own units.** Metric or US, with one switch for weight, height and food amounts. "6 oz chicken" or "half a kilo of watermelon" is understood in both.
- **Private.** No account, no CaloLens server, no ads and no tracking. The diary is encrypted. Meal photos stay in the app's own storage on the phone, and you can delete them or switch them off.
- **Your backup, your choice.** One file for a new phone or to keep safe. Lock it with a passphrase, or save it as a normal ZIP that any computer opens. Add your meal photos with one switch. API keys are never in it.
- **Works offline.** Search, typed meals, nutrition tables, your own foods, products you used before, goals, workouts and trends need no internet. Quick match suggests dishes from a photo on the phone.

CaloLens gives estimates. It is not a medical device and does not replace advice from a professional.

## How a meal becomes numbers

```mermaid
flowchart LR
  A["Photo, voice or text"] --> B["AI names the foods"]
  B --> C["Food database on the phone"]
  C --> D["Plain code works out the range"]
  P["Packet: barcode or table"] --> E
  D --> E["You check it"]
  E --> F[("Encrypted diary")]
```

Without an AI provider, typed meals are understood on the phone, and search and packets work as well. *How CaloLens works* in the app explains each step with drawings.

## Install

Download the APK from [Releases](../../releases). `arm64` suits almost all phones from recent years. Take `universal` if it does not install. Android asks you to allow installs from your browser or file manager. Android 8.0 or later is needed.

**Updating:** from v0.2.1 on, install the new APK over the old one. Your diary and settings stay. v0.1.0 and v0.2.0 had temporary signing keys, so they need this once: save a backup in Settings, uninstall, install the new version and restore the backup.

## AI is optional

You use your own key, and the app talks to the provider directly. The provider bills you.

The **Engine** page in Settings gives each job to a provider and a model: reading a photo, understanding words, choosing the right food and amount, writing the summary, turning speech into text and reading aloud. Several providers can work together. The page suggests a setup for the keys you have.

| Provider | Photo | Text | Voice | Read aloud |
| - | - | - | - | - |
| Sarvam AI (suggested) | Yes | Yes | Yes | Yes |
| Google (Gemini API) | Yes | Yes | Yes | Yes |
| OpenAI | Yes | Yes | Yes | No |
| Anthropic | Yes | Yes | No | No |
| Your own OpenAI-compatible address (HTTPS) | Depends on the model | Yes | With a speech model | No |

Before the first use, the app shows what is sent. Photos are made smaller and lose their location first. The key stays in the phone's secure storage. The privacy screen lists each call, and for Sarvam an estimated cost.

Only the Sarvam connection was tested with a real key. The others are tested against their documented formats.

**About Google:** its [terms](https://ai.google.dev/gemini-api/terms) say that the Gemini API is for professional or business purposes, not for consumer use. With a free key, Google may use what you send to improve its products, and people may read it. The app says so before you agree.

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

[System design](docs/system-design.md) · [Design system](DESIGN.md) · [Implementation plan](docs/implementation-plan.md) · [Goals and training](docs/goals-and-training.md) · [Threat model](docs/threat-model.md) · [Model checks](docs/model-checks.md)

## Licences and sources

The code is under [AGPL-3.0](LICENSE). Data and models have their own terms:

- USDA FoodData Central: public domain (CC0 1.0)
- UK food data: [Composition of foods integrated dataset (CoFID) 2021](https://www.gov.uk/government/publications/composition-of-foods-integrated-dataset-cofid). Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)
- Our recipes: CC0 1.0
- [Space Grotesk](https://github.com/floriankarsten/space-grotesk) typeface: SIL Open Font License 1.1
- Names of days and months: Flutter and [Unicode CLDR](https://cldr.unicode.org), Unicode License v3
- Icons from [Phosphor Icons](https://phosphoricons.com): MIT licence. Four food icons from [Lucide](https://lucide.dev): ISC licence
- The logos of Sarvam AI, Google, OpenAI and Anthropic belong to their owners. They only show which provider you use, and do not mean that these companies made or endorse CaloLens. The drawing for Google is from Phosphor Icons. The last two come from [Lobe Icons](https://github.com/lobehub/lobe-icons): MIT licence
- Pictures of foods: volunteers of [Wikimedia Commons](https://commons.wikimedia.org), each under its own free licence. [All names, licences and links](pictures/catalog.json). Made smaller, and some are cut
- Packaged foods: [Open Food Facts](https://world.openfoodfacts.org), Open Database License. Fetched when you scan a barcode or tap to search, and kept apart from the other data
- [PP-OCRv6 tiny](https://huggingface.co/PaddlePaddle/PP-OCRv6_tiny_rec_onnx) by PaddlePaddle for reading nutrition tables: Apache 2.0. Converted for phones and cut to the characters on packets with `tools/text_reader/convert.py`
- SigLIP 2 by Google for Quick match: Apache 2.0, downloaded only if you ask for it
- Meal photos in the pictures above: [indian-foods-dataset](https://huggingface.co/datasets/bharat-raghunathan/indian-foods-dataset), listed as CC0
