#!/usr/bin/env python3
"""Builds the bundled food database.

    python3 build.py --data DIR --version 2026.12 --out ../../app/assets/food/core.sqlite

DIR holds the files that sources/fetch.py downloads. The output holds only open
data: USDA FoodData Central (CC0), the UK's CoFID (Open Government Licence) and
the project's own recipes, whose nutrients are calculated from their
ingredients. It needs Dart, which gives each food its kind.
"""

import argparse
import hashlib
import json
import pathlib
import re
import sqlite3
import subprocess
import sys

import yaml

from text import fold_spelling, normalise
from uk import load_uk

HERE = pathlib.Path(__file__).parent
SCHEMA_VERSION = 2

# USDA nutrient number -> column.
NUTRIENTS = {
    "203": "protein",
    "204": "fat",
    "205": "carbs",
    "291": "fiber",
    "269": "sugar",
    "606": "sat_fat",
    "307": "sodium_mg",
}
COLUMNS = ["kcal", "protein", "carbs", "fat", "fiber", "sugar", "sat_fat", "sodium_mg"]
REQUIRED = ["kcal", "protein", "carbs", "fat"]
UNITS = {
    "gram", "ml", "piece", "katori", "bowl", "cup", "glass", "plate", "ladle",
    "tablespoon", "teaspoon", "slice", "serving",
}
UNIT_IDS = {"tablespoon": "tbsp", "teaspoon": "tsp", "gram": "g"}
UK_FILE = "cofid_2021.xlsx"
SKIP_CATEGORIES = ("baby", "human milk", "infant", "formula")


class BuildError(Exception):
    pass


def usda_nutrients(food):
    """Per-100 g values, or None when a required value is missing."""
    raw = {}
    for n in food.get("foodNutrients", []):
        number = str(n.get("nutrient", {}).get("number", ""))
        if n.get("amount") is not None:
            raw[number] = float(n["amount"])
    out = {col: raw.get(num) for num, col in NUTRIENTS.items()}
    # Foundation foods list sugars as 269.3 and energy as Atwater factors.
    if out["sugar"] is None:
        out["sugar"] = raw.get("269.3")
    kcal = raw.get("208", raw.get("958", raw.get("957")))
    if out["fat"] is None:
        out["fat"] = raw.get("298")
    if out["carbs"] is None:
        out["carbs"] = raw.get("205.2")
    if any(out[c] is None for c in ("protein", "carbs", "fat")):
        return None
    # Carbohydrate by difference can come out slightly negative.
    out = {k: (None if v is None else max(0.0, v)) for k, v in out.items()}
    if kcal is None:
        kcal = 4 * out["protein"] + 4 * out["carbs"] + 9 * out["fat"]
    out["kcal"] = kcal
    return out


# The weight of something else: what comes out of a cup of dry rice or of nuts in
# their shell, a pound of raw meat, or the powder that makes half a cup.
OTHER_WEIGHT = re.compile(
    r"guideline|(?<!fluid \()yields|yield from|edible yield|dry, yield|to make|makes about|(topping|skin) from"
)
# "1 oz (23 whole kernels)" is no piece, and "1 envelope (1 tbsp)" no spoon.
PACKED = re.compile(r"^(\d+ )?(oz|lb|package|packet|envelope|scoop)\b")
# A bag of crisps, a whole pizza and a whole fish are many pieces.
MANY = {"bag", "order", "bowl", "can", "pot", "drink", "pizza", "fish"}
SPOONS = {
    "cup": ["cup", "cups"],
    "tbsp": ["tbsp", "tablespoon", "tablespoons"],
    "tsp": ["tsp", "teaspoon", "teaspoons"],
}


def how_many(text, unit):
    """2 for "serving (2 tbsp)" and 0.5 for "serving 1/2 cup"."""
    names = "|".join(SPOONS[unit])
    first = re.search(rf"\b(?:{names})\b", text)
    n = first and re.search(r"(?:(\d+)[- ])?(?:(\d+)/(\d+)|(\d*\.?\d+)) (?:(?:heaping|rounded|level) )?$", text[: first.start()])
    if not n:
        return 1
    whole, top, bottom, plain = n.groups()
    if plain:
        return float(plain) or 1
    return int(whole or 0) + int(top) / int(bottom)


def usda_servings(food):
    """Household measures worth offering, at most one per unit."""
    found = {}  # unit: (preference, grams)
    head = normalise(food.get("description", "")).split()[:1]
    for p in food.get("foodPortions", []):
        grams = p.get("gramWeight")
        amount = p.get("amount") or 1
        text = " ".join(
            str(x)
            for x in (
                p.get("modifier"),
                p.get("portionDescription"),
                (p.get("measureUnit") or {}).get("name"),
            )
            if x and x != "undetermined"
        ).lower()
        if not grams or OTHER_WEIGHT.search(text) or PACKED.search(text):
            continue
        ordered = [w for w in normalise(text).split() if not w.isdigit()]
        words = set(ordered)
        # "1 banana" for "Banana, raw" and "1 date" for "Dates".
        itself = len(ordered) == 1 and head and head[0].startswith(ordered[0])
        unit = None
        if "quantity not specified" in text:
            # USDA's typical amount when someone does not say how much.
            unit = "serving"
        elif words & {"tablespoon", "tbsp"}:
            unit = "tbsp"
        elif words & {"teaspoon", "tsp"}:
            unit = "tsp"
        elif "cup" in words:
            unit = "cup"
        elif itself:
            unit = "piece"
        elif words & {"slice", "slices"}:
            unit = "slice"
        elif ordered[:1] == ["piece"] or (
            words & {"medium", "piece", "fruit", "egg", "large", "whole", "each"} and not words & MANY
        ):
            unit = "piece"
        if unit is None:
            continue
        count = how_many(text, unit) if unit in SPOONS else 1
        per_unit = round(float(grams) / float(amount) / count, 1)
        # The plain measure is best ("1 cup" before "1 cup, mashed"), then the
        # medium size, then whichever comes first.
        plain = itself or (len(ordered) == 1 and ordered[0] not in ("medium", "large"))
        # "1 piece, large pizza" beats "1 medium pizza".
        plain = plain or ordered[:1] == ["piece"]
        preference = 2 if plain else 1 if "medium" in words else 0
        if per_unit > 0 and (unit not in found or preference > found[unit][0]):
            found[unit] = (preference, per_unit)
    grams = {u: g for u, (_, g) in found.items()}
    usual = grams.get("serving")
    drink = any("fl oz" in str(p.get("portionDescription")) for p in food.get("foodPortions", []))
    # A whole melon or roast is not a portion, and a drink has no pieces.
    piece = grams.get("piece", 0)
    if drink or piece > 600 or (usual and piece > 4 * usual):
        grams.pop("piece", None)
    order = ["piece", "serving", "slice", "cup", "tbsp", "tsp"]
    # "1 slice" says more than "1 serving" when both weigh the same.
    same = next((u for u in ("piece", "slice", "cup", "tbsp", "tsp") if usual and grams.get(u) == usual), None)
    if same:
        del grams["serving"]
        if "piece" not in grams:
            order.sort(key=lambda u: u != same)
    # Nobody takes a cup of oil.
    kcal = (usda_nutrients(food) or {}).get("kcal", 0)
    if "tbsp" in grams and grams.get("cup", 0) * kcal / 100 > 800:
        order.sort(key=lambda u: u == "cup")
    return [{"unit": u, "grams": grams[u]} for u in order if u in grams]


def load_usda(folder):
    """Returns (foods, versions). Each food has id, name, values, servings."""
    foods, versions = [], []
    files = sorted(pathlib.Path(folder).glob("**/*.json"))
    if not files:
        raise BuildError(f"No USDA JSON files in {folder}")
    for path in files:
        data = json.loads(path.read_text(encoding="utf-8"))
        for key, items in data.items():
            if not isinstance(items, list):
                continue
            versions.append(path.name)
            for f in items:
                if not isinstance(f, dict) or "fdcId" not in f:
                    continue
                category = f.get("foodCategory") or f.get("wweiaFoodCategory") or {}
                category = (
                    category.get("description")
                    or category.get("wweiaFoodCategoryDescription")
                    or ""
                ).lower()
                if any(s in category for s in SKIP_CATEGORIES):
                    continue
                values = usda_nutrients(f)
                if values is None:
                    continue
                foods.append(
                    {
                        "id": f"usda:{f['fdcId']}",
                        "source": "usda",
                        "dataset": key,
                        "name": " ".join(f["description"].split()),
                        "cuisine": None,
                        "added_fat": None,
                        "servings": usda_servings(f),
                        "aliases": [],
                        **values,
                    }
                )
    return foods, versions


def check_plausible(food):
    values = [food[c] for c in REQUIRED]
    if any(v is None or v < 0 for v in values):
        return "missing or negative value"
    if food["kcal"] > 905:
        return f"{food['kcal']:.0f} kcal per 100 g"
    if food["protein"] + food["carbs"] + food["fat"] > 105:
        return "macros weigh more than the food"
    return None


def compile_recipe(dish, cuisine, ingredients, by_name):
    """Calculates per-100 g nutrients from ingredient weights."""
    where = f"recipe {dish['id']}"
    cooked = float(dish["cooked"])
    if cooked <= 0:
        raise BuildError(f"{where}: cooked weight must be positive")
    totals = dict.fromkeys(COLUMNS, 0.0)
    fat = 0.0
    for key, grams in dish["ingredients"].items():
        if key not in ingredients:
            raise BuildError(f"{where}: unknown ingredient {key!r}")
        spec = ingredients[key]
        source = "uk" if "uk" in spec else "usda"
        food = by_name.get((source, spec[source]))
        if food is None:
            raise BuildError(f"ingredient {key!r}: no {source.upper()} food {spec[source]!r}")
        for c in COLUMNS:
            # One unknown ingredient value makes the dish value unknown.
            if totals[c] is not None:
                v = food[c]
                totals[c] = None if v is None else totals[c] + v * grams / 100
        if spec.get("fat"):
            fat += food["fat"] * grams / 100
    dry = sum(dish["ingredients"].values())
    if cooked < dry * 0.3 or cooked > dry * 12:
        raise BuildError(f"{where}: cooked weight {cooked:g} does not fit {dry:g} g of ingredients")
    servings = []
    for unit, grams in dish["servings"].items():
        if unit not in UNITS or grams <= 0:
            raise BuildError(f"{where}: bad serving {unit}: {grams}")
        servings.append({"unit": UNIT_IDS.get(unit, unit), "grams": grams})
    if not servings:
        raise BuildError(f"{where}: needs at least one serving")
    out = {c: None if v is None else v * 100 / cooked for c, v in totals.items()}
    food = {
        "id": f"recipe:{dish['id']}",
        "source": "recipe",
        "name": dish["name"],
        "cuisine": cuisine,
        "added_fat": fat * 100 / cooked,
        "servings": servings,
        "aliases": [
            (alias, lang) for lang, names in (dish.get("aliases") or {}).items() for alias in names
        ],
        **out,
    }
    problem = check_plausible(food)
    if problem:
        raise BuildError(f"{where}: {problem}")
    return food


def load_recipes(folder, ingredients, by_name):
    foods, seen = [], set()
    for path in sorted(pathlib.Path(folder).glob("*.yaml")):
        data = yaml.safe_load(path.read_text(encoding="utf-8"))
        for dish in data["dishes"]:
            if dish["id"] in seen:
                raise BuildError(f"duplicate recipe id {dish['id']}")
            seen.add(dish["id"])
            foods.append(compile_recipe(dish, data["cuisine"], ingredients, by_name))
    return foods


def add_translations(folder, dishes):
    """The app shows our dishes in its own language, so search must find them
    under the names it shows."""
    taken = {fold_spelling(n) for d in dishes for n in [d["name"]] + [a for a, _ in d["aliases"]]}
    for path in sorted(pathlib.Path(folder).glob("app_*.arb")):
        texts = json.loads(path.read_text(encoding="utf-8"))
        names = dict(re.findall(r"(\w+)\{([^{}]+)\}", texts.get("dishName", "").partition("select,")[2]))
        for dish in dishes:
            name = names.get(dish["id"].removeprefix("recipe:"))
            if name is None:
                continue
            # The part in brackets is an explanation or a second name.
            for part in filter(None, re.split(r"\s*[()]\s*", name)):
                key = fold_spelling(part)
                if key not in taken:
                    taken.add(key)
                    dish["aliases"].append((part, texts["@@locale"]))


def add_staples(file, foods, dishes):
    """Gives common foods their everyday names. Returns those foods."""
    path = pathlib.Path(file)
    if not path.exists():
        return []
    taken = {fold_spelling(n) for d in dishes for n in [d["name"]] + [a for a, _ in d["aliases"]]}
    by_name = {}
    for f in foods:
        # Survey foods are described as eaten and have the best measures.
        if f["name"] not in by_name or f["dataset"] == "SurveyFoods" and by_name[f["name"]]["source"] == "usda":
            by_name[f["name"]] = f
    staples = []
    for name, aliases in yaml.safe_load(path.read_text(encoding="utf-8")).items():
        food = by_name.get(name)
        if food is None:
            raise BuildError(f"staples: no food {name!r}")
        for lang, names in aliases.items():
            for alias in names:
                key = fold_spelling(alias)
                if key in taken:
                    raise BuildError(f"staples: {alias!r} is already used")
                food["aliases"].append((alias, lang))
        taken |= {fold_spelling(a) for a, _ in food["aliases"]}
        staples.append(food)
    return staples


def join_same(file, foods, dishes, uk):
    """Marks the pairs in same.yaml, so that a search shows only one of them.
    Returns the UK foods in them."""
    path = pathlib.Path(file)
    if not path.exists():
        return []
    ours = {}
    for f in [*foods, *dishes]:
        # As for the everyday names, the food as eaten wins.
        for key in (f["name"], f["id"]):
            if key not in ours or f.get("dataset") == "SurveyFoods":
                ours[key] = f
    theirs, joined = {f["name"]: f for f in uk}, []
    for key, name in yaml.safe_load(path.read_text(encoding="utf-8")).items():
        a, b = ours.get(key), theirs.get(name)
        if a is None or b is None:
            raise BuildError(f"same: no food {key if a is None else name!r}")
        a["same"] = b["same"] = a["id"]
        b["aliases"] = list(a["aliases"])
        b["servings"] = b["servings"] or a["servings"]
        joined.append(b)
    return joined


def dart_kinds(names):
    """The kind of each food, from the rules the app has for its signs."""
    core = HERE.parents[1] / "packages/food_core"
    r = subprocess.run(
        ["dart", "run", "tool/kinds.dart"], cwd=core, input="\n".join(names) + "\n",
        capture_output=True, text=True, encoding="utf-8",
    )
    kinds = r.stdout.split()
    if r.returncode or len(kinds) != len(names):
        raise BuildError(f"kinds: {r.stderr.strip() or 'one answer for each name was expected'}")
    return kinds


def link_pictures(file, foods):
    """Each food's picture, and whether it only shows something similar."""
    path = pathlib.Path(file)
    if not path.exists():
        return
    links = {
        food: (picture, near)
        for picture, groups in json.loads(path.read_text(encoding="utf-8")).items()
        for near, ids in ((0, groups.get("is", [])), (1, groups.get("near", [])))
        for food in ids
    }
    for f in foods:
        f["picture"], f["near"] = links.get(f["id"], (None, 0))


def write_pack(path, foods, meta):
    path = pathlib.Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.unlink(missing_ok=True)
    db = sqlite3.connect(path)
    db.executescript(
        """
        PRAGMA page_size = 4096;
        CREATE TABLE meta (key TEXT PRIMARY KEY, value TEXT NOT NULL) WITHOUT ROWID;
        CREATE TABLE foods (
          rowid INTEGER PRIMARY KEY, id TEXT NOT NULL UNIQUE, source TEXT NOT NULL,
          name TEXT NOT NULL, cuisine TEXT,
          kcal REAL NOT NULL, protein REAL NOT NULL, carbs REAL NOT NULL, fat REAL NOT NULL,
          fiber REAL, sugar REAL, sat_fat REAL, sodium_mg REAL,
          added_fat REAL, servings TEXT NOT NULL,
          -- The same food in another source has the same value here.
          same TEXT,
          kind TEXT NOT NULL,
          -- A picture in pictures/v2. With near it shows something similar.
          picture TEXT, near INTEGER NOT NULL);
        CREATE INDEX foods_kind ON foods (kind);
        CREATE TABLE aliases (food INTEGER NOT NULL, alias TEXT NOT NULL, lang TEXT NOT NULL);
        CREATE INDEX aliases_food ON aliases (food);
        -- Marks (M*) must count as letters, or Indic words split at vowel signs.
        CREATE VIRTUAL TABLE words USING fts5(
          text, content='', prefix='2 3',
          tokenize="unicode61 remove_diacritics 0 categories 'L* M* N* Co'");
        CREATE VIRTUAL TABLE grams USING fts5(text, content='', detail=none, tokenize='trigram');
        """
    )
    for i, f in enumerate(foods, 1):
        db.execute(
            "INSERT INTO foods VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)",
            [i, f["id"], f["source"], f["name"], f["cuisine"]]
            + [None if f[c] is None else round(f[c], 2) for c in COLUMNS]
            + [
                None if f["added_fat"] is None else round(f["added_fat"], 2),
                json.dumps(f["servings"], separators=(",", ":")),
                f.get("same"),
                f["kind"],
                f.get("picture"),
                f.get("near", 0),
            ],
        )
        db.executemany("INSERT INTO aliases VALUES (?,?,?)", [(i, a, l) for a, l in f["aliases"]])
        names = [f["name"]] + [a for a, _ in f["aliases"]]
        text = " ".join(dict.fromkeys(t for n in names for t in (normalise(n), fold_spelling(n))))
        db.execute("INSERT INTO words (rowid, text) VALUES (?,?)", (i, text))
        if f["source"] == "recipe" or len(f["name"]) <= 60:
            db.execute("INSERT INTO grams (rowid, text) VALUES (?,?)", (i, text))
    db.executemany("INSERT INTO meta VALUES (?,?)", sorted(meta.items()))
    db.execute(f"PRAGMA user_version = {SCHEMA_VERSION}")
    db.commit()
    db.execute("INSERT INTO words (words) VALUES ('optimize')")
    db.execute("INSERT INTO grams (grams) VALUES ('optimize')")
    db.commit()
    db.execute("VACUUM")
    db.close()


def build(
    data_dir,
    out,
    recipes=HERE / "recipes",
    ingredients_file=HERE / "ingredients.yaml",
    staples_file=HERE / "staples.yaml",
    same_file=HERE / "same.yaml",
    links_file=HERE.parents[1] / "pictures/links.json",
    uk=(),
    kinds=dart_kinds,
    texts=None,
    version="dev",
):
    ingredients = yaml.safe_load(pathlib.Path(ingredients_file).read_text(encoding="utf-8"))
    usda, files = load_usda(data_dir)
    by_name = {}
    for f in usda:
        # SR Legacy has the most complete values, so it wins for ingredients.
        key = ("usda", f["name"])
        if key not in by_name or f["dataset"] == "SRLegacyFoods":
            by_name[key] = f
    by_name |= {("uk", f["name"]): f for f in uk}
    dishes = load_recipes(recipes, ingredients, by_name)
    if texts:
        add_translations(texts, dishes)
    kept, dropped = [], []
    for f in [*usda, *uk]:
        (dropped if check_plausible(f) else kept).append(f)
    staples = add_staples(staples_file, kept, dishes)
    staples += join_same(
        same_file,
        [f for f in kept if f["source"] == "usda"],
        dishes,
        [f for f in kept if f["source"] == "uk"],
    )
    everything = [*dishes, *kept]
    for f, kind in zip(everything, kinds([f["name"] for f in everything])):
        f["kind"] = kind
    link_pictures(links_file, everything)
    # A UK food can be here twice, by its own and as one of a pair.
    staples = list({f["id"]: f for f in staples}.values())
    first = {f["id"] for f in staples}
    write_pack(
        out,
        # The app searches the first rows more thoroughly.
        dishes + staples + [f for f in kept if f["id"] not in first],
        {
            "version": version,
            "usda_files": ", ".join(sorted(set(files))),
            "usda_licence": "CC0 1.0 (public domain), USDA FoodData Central",
            **(
                {
                    "uk_files": UK_FILE,
                    "uk_licence": "Open Government Licence v3.0, CoFID 2021, Public Health England",
                }
                if uk
                else {}
            ),
            "recipe_licence": "CC0 1.0, CaloLens contributors. Calculated from their ingredients",
            "recipe_status": "First draft, not checked by weighing",
        },
    )
    return dishes, kept, dropped


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--data", required=True)
    p.add_argument("--out", required=True)
    p.add_argument("--version", default="dev")
    a = p.parse_args()
    try:
        dishes, kept, dropped = build(
            a.data,
            a.out,
            uk=load_uk(pathlib.Path(a.data) / UK_FILE),
            texts=HERE.parents[1] / "app/lib/l10n",
            version=a.version,
        )
    except BuildError as e:
        sys.exit(f"Build stopped: {e}")
    out = pathlib.Path(a.out)
    # The app checks this before it opens the file.
    manifest = {"version": a.version, "sha256": hashlib.sha256(out.read_bytes()).hexdigest()}
    out.with_name("manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    size = out.stat().st_size / 1e6
    british = sum(f["source"] == "uk" for f in kept)
    print(f"{len(dishes)} dishes, {len(kept) - british} USDA foods, {british} UK foods, {len(dropped)} dropped, {size:.1f} MB")
    print(f"{sum(f.get('picture') is None for f in [*dishes, *kept])} without a picture")
    for d in sorted(dishes, key=lambda d: -d["kcal"]):
        s = d["servings"][0]
        print(
            f"  {d['name']:<32}{d['kcal']:6.0f} kcal/100 g"
            f"{d['kcal'] * s['grams'] / 100:7.0f} per {s['unit']} ({s['grams']} g)"
        )


if __name__ == "__main__":
    main()
