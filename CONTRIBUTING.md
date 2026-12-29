# Contributing

Thank you for helping. Corrections to recipes, food names and translations are as welcome as code.

## Set up

You need Flutter 3.50.4 and, for Android, JDK 21 and the Android SDK (platform 36).

```sh
flutter pub get
cd app && flutter run
```

## Checks

CI runs these for every pull request:

```sh
dart format app/lib app/test packages
flutter analyze
(cd packages/food_core && dart test)
(cd packages/training_core && dart test)
(cd packages/ai_core && dart test)
(cd app && flutter test)
(cd tools/food_db_builder && python3 -m pytest)
python3 tools/pictures/build.py --check
python3 site/build.py --check
```

## Where things are

| Folder | What |
| - | - |
| `app/` | The Flutter app |
| `packages/food_core/` | Nutrition maths, goals, portions, matching, offline text parser. Plain Dart |
| `packages/training_core/` | Exercises, starter plans and training maths. Plain Dart |
| `packages/ai_core/` | AI providers, reply checks. Plain Dart |
| `prompts/` | The text sent to AI models. Run `dart run tool/embed_prompts.dart` in `packages/ai_core` after a change |
| `tools/food_db_builder/` | Builds the food database from USDA and UK data and our recipes |
| `tools/text_reader/` | Converts the model that reads nutrition tables |
| `app/lib/l10n/` | All text of the app, one file for each language |
| `tools/l10n/` | Builds the names of days and months that Flutter does not have |
| `pictures/` | Pictures of foods with their makers and licences. The app downloads them from here |
| `tools/pictures/` | Adds, checks and packs the pictures |
| `site/` | The website: one template, all texts in `en.json` and `hi.json`, and `build.py` |
| `tools/quick_match/` | Builds the dish vectors for on-device photo suggestions |

## Recipes

Our dishes are YAML files in `tools/food_db_builder/recipes/`. Each lists ingredients in grams, the cooked weight and household measures. Weigh a real one if you can and say so in the pull request. Please do not copy values from IFCT, INDB or commercial apps: their licences do not allow it.

## Translations

Each language has a file `app/lib/l10n/app_<code>.arb`. Find the English text in `app_en.arb`, take its key, and correct the text under the same key in your language. Words in curly brackets, such as `{kcal}`, are filled in by the app and stay as they are. Then run `flutter gen-l10n` in `app/`.

The names of our dishes are in `dishName` in the same files. After a change there, build the food database again (see `tools/food_db_builder/`), so that search finds the new name.

You do not need to know how to code. An [issue](../../issues/new) with the wrong text and a better one is enough.

## Rules for changes

- [AGENTS.md](AGENTS.md) has the rules for design, ease of use, touch feedback and documents. They count for everyone.
- Nutrients come from a food database or the user. AI values are allowed only for unmatched foods, and always labelled.
- No analytics, no ads, no server.
- New text goes in `app/lib/l10n/app_en.arb` and in the file of every other language. A test checks that none is missing. Write plainly, without praise or blame about food.
- Never commit API keys or signing keys.

By contributing you agree that your work is licensed under AGPL-3.0.
