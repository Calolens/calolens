"""Builds a pack with made-up numbers for tests. Never ship its output.

    python3 fixture.py ../../app/test/fixtures/food_fixture.sqlite
"""

import json
import pathlib
import sys
import tempfile
import zlib

import yaml

import build


def main(out):
    ingredients = yaml.safe_load((build.HERE / "ingredients.yaml").read_text(encoding="utf-8")).values()
    names = [i["usda"] for i in ingredients if "usda" in i]
    foods = []
    for n, name in enumerate(dict.fromkeys(names), 1):
        r = zlib.crc32(name.encode())
        fat = 100 if name.startswith(("Oil", "Butter")) else r % 7
        protein, carbs = (0, 0) if fat == 100 else (r // 7 % 10, r // 70 % 25)
        values = {"208": 4 * protein + 4 * carbs + 9 * fat, "203": protein, "205": carbs, "204": fat, "291": 2}
        foods.append({
            "fdcId": n,
            "description": name,
            "foodNutrients": [{"nutrient": {"number": k}, "amount": v} for k, v in values.items()],
        })
    uk = [
        {
            "id": f"uk:0-{n}", "source": "uk", "dataset": "CoFID", "name": name, "cuisine": None,
            "added_fat": None, "servings": [], "aliases": [],
            "kcal": 150, "protein": 10, "carbs": 5, "fat": 10, "fiber": 1, "sugar": None, "sat_fat": 4,
            "sodium_mg": 20,
        }
        for n, name in enumerate([i["uk"] for i in ingredients if "uk" in i] + ["Cucumber, raw, flesh and skin"], 1)
    ]
    with tempfile.TemporaryDirectory() as d:
        (pathlib.Path(d) / "a.json").write_text(json.dumps({"SRLegacyFoods": foods}))
        same = pathlib.Path(d) / "same.yaml"
        same.write_text('"Cucumber, with peel, raw": "Cucumber, raw, flesh and skin"')
        build.build(d, out, uk=uk, staples_file="none", same_file=same, links_file="none", version="FIXTURE")


if __name__ == "__main__":
    main(sys.argv[1])
