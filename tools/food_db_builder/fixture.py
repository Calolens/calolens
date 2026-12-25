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
    names = [i["usda"] for i in yaml.safe_load((build.HERE / "ingredients.yaml").read_text(encoding="utf-8")).values()]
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
    with tempfile.TemporaryDirectory() as d:
        (pathlib.Path(d) / "a.json").write_text(json.dumps({"SRLegacyFoods": foods}))
        build.build(d, out, version="FIXTURE")


if __name__ == "__main__":
    main(sys.argv[1])
