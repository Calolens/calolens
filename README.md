# CaloLens

A free, open-source calorie and macro tracker for Android, made for Indian meals. Say it, type it or take a photo, check the result, and save it to a diary that stays on your phone.

| Diary | Photo to foods | Check before saving | Summary |
| - | - | - | - |
| ![The day so far: calories eaten as the largest number, a goal bar, and protein, carbs and fat](docs/images/diary.png) | ![A photo of dal, rice, naan and salad, ready to analyse](docs/images/photo.png) | ![The foods found in the photo, with a question about the portion](docs/images/review.png) | ![The saved meal with a short summary in Malayalam](docs/images/summary.png) |

- **Your own language.** The app is in English and the 22 languages of the Eighth Schedule of the Indian Constitution. Log by voice, text or photo in many of them, and get a summary in 11, which can also be read aloud.
- **Numbers come from data, not from AI.** AI names the food. A food database and plain code calculate the nutrients as a range, and you confirm them.
- **Indian dishes built in.** 76 dishes with names in several languages and measures such as katori and piece, plus about 13,000 foods from USDA FoodData Central and 2,600 from the UK. Almost all have a picture.
- **Your food database.** Look through every food, filter the list, correct any number, name or picture, add your own foods, and choose which sources the search uses.
- **Scan a packet.** One camera for the barcode and the printed nutrition table. The table is read on the phone, without internet, and you compare the numbers with the photo before you save the food as your own.
- **Goals and training.** A goal calculator with macros you can edit, a workout log with a moving figure and tips for each of its 74 exercises, a check-in every two weeks and ten short guides with their studies, in English and Hindi. [How the numbers are worked out](docs/goals-and-training.md).
- **Works offline.** Search, typed meals, your own foods, products you used before, goals and trends need no internet. Quick match suggests dishes from a photo on the phone.
- **Private.** No account, no CaloLens server, no ads and no tracking. The diary is encrypted. Meal photos stay in the app's own storage on the phone, and you can delete them or switch them off. Backup is a file you encrypt with your own passphrase; it holds the pictures you chose for foods, but not the meal photos.

CaloLens gives estimates. It is not a medical device and does not replace advice from a professional.

## Install

Download the APK from [Releases](../../releases). `arm64` suits almost all phones from recent years. Take `universal` if it does not install. Android asks you to allow installs from your browser or file manager. Android 8.0 or later is needed.

**Updating:** from v0.2.1 on, install the new APK over the old one. Your diary and settings stay. v0.1.0 and v0.2.0 had temporary signing keys, so they need this once: save an encrypted backup in Settings, uninstall, install the new version and restore the backup.

## AI is optional

You use your own key, and the app talks to the provider directly. The provider bills you.

The **Engine** page in Settings gives each job to a provider and a model: reading a photo, understanding words, choosing the right food and amount, writing the summary, turning speech into text and reading aloud. Several providers can work together. The page suggests a setup for the keys you have, and *How CaloLens works* explains each step with drawings.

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
- **Goals are estimates.** They follow published formulas and studies. No doctor or dietitian has checked them for this app.
- Tested on Android 11 and 12 emulators, on Android 11 with real Sarvam calls. Hindi, Urdu, Kashmiri, Manipuri and Santali were opened on Android 11, the other languages only in drawn pages on a computer. The camera, the microphone and real phones still need testing.
- **Quick match has not been seen working on a phone.** It gives answers on a computer with the same code and model. On our slow software emulator the model started but did not finish within ten minutes, so its speed on a real phone is unknown.
- **The translations were written by AI** and checked by a second AI, not yet by native speakers. Bodo, Dogri, Kashmiri, Konkani, Maithili, Manipuri, Sanskrit, Santali and Sindhi are marked Beta, because they probably have more mistakes. Please [report](../../issues/new) what reads wrong. The USDA foods, UK foods and packaged products keep the names they came with.
- Built to run on iOS too, but not yet built or tested there.
- Not included yet: reminders, app lock, health app sync.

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
- Meal photo in the pictures above: [indian-foods-dataset](https://huggingface.co/datasets/bharat-raghunathan/indian-foods-dataset), listed as CC0
