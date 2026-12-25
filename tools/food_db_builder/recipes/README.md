# Indian recipe pack

Each dish is a list of raw ingredients in grams plus the weight of the finished dish. The builder looks up every ingredient in USDA FoodData Central and calculates the nutrients per 100 g. No nutrient value is typed by hand, and nothing is copied from IFCT 2017 or INDB.

| Field | Meaning |
| - | - |
| `id` | Permanent. Diary entries point to it, so never rename it |
| `ingredients` | Grams of each key in `ingredients.yaml`. For fried food, list only the oil that is absorbed |
| `cooked` | Weight of the finished dish in grams, after water is added or lost |
| `servings` | Household measure to grams |
| `aliases` | Other names by language code |

**These are first-draft home-style recipes.** Ingredient amounts, cooked weights, serving weights and local-language names have not been checked by weighing or by native speakers. Corrections are very welcome. Weigh the dish if you can, and say so in the pull request.

Licence: CC0 1.0 for the recipe files.
