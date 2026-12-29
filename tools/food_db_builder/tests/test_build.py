"""Builder tests. They use made-up foods, never real nutrition data."""

import json
import pathlib
import sqlite3
import sys

import pytest
import yaml

HERE = pathlib.Path(__file__).parent
sys.path.insert(0, str(HERE.parent))

import build  # noqa: E402
import uk  # noqa: E402
from text import fold_spelling, normalise  # noqa: E402


def usda(fid, name, kcal, protein, carbs, fat, **extra):
    nums = {"208": kcal, "203": protein, "205": carbs, "204": fat, **extra.pop("more", {})}
    return {
        "fdcId": fid,
        "description": name,
        "foodNutrients": [{"nutrient": {"number": k}, "amount": v} for k, v in nums.items() if v is not None],
        **extra,
    }


GRAIN = usda(1, "Test grain", 360, 8, 80, 1, more={"291": 2})
OIL = usda(2, "Test oil", 900, 0, 0, 100, more={"291": 0})


@pytest.fixture
def world(tmp_path):
    (tmp_path / "usda").mkdir()
    (tmp_path / "recipes").mkdir()

    def go(foods=(GRAIN, OIL), dish=None, others=()):
        dish = {
            "id": "x", "name": "Test dish", "ingredients": {"grain": 100, "oil": 10}, "cooked": 300,
            "servings": {"katori": 150}, "aliases": {"ml": ["ഇഡ്ഡലി"], "hi": ["सांभर"], "en": ["sambhar"]},
            **(dish or {}),
        }
        (tmp_path / "usda/a.json").write_text(json.dumps({"SRLegacyFoods": list(foods)}))
        (tmp_path / "recipes/r.yaml").write_text(yaml.safe_dump({"cuisine": "test", "dishes": [dish]}))
        (tmp_path / "i.yaml").write_text(yaml.safe_dump({"grain": {"usda": "Test grain"}, "oil": {"usda": "Test oil", "fat": True}}))
        out = tmp_path / "out.sqlite"
        build.build(
            tmp_path / "usda",
            out,
            tmp_path / "recipes",
            tmp_path / "i.yaml",
            tmp_path / "staples.yaml",
            tmp_path / "same.yaml",
            tmp_path / "links.json",
            uk=others,
            kinds=lambda names: ["other" for _ in names],
        )
        return sqlite3.connect(out)

    return go


def test_recipe_is_calculated_from_ingredients(world):
    row = world().execute("SELECT kcal, carbs, fat, fiber, sugar, added_fat, servings FROM foods WHERE id='recipe:x'").fetchone()
    assert row[0] == pytest.approx((360 + 90) / 3)
    assert row[1] == pytest.approx(80 / 3, abs=0.01)
    assert row[2] == pytest.approx(11 / 3, abs=0.01)
    assert row[3] == pytest.approx(2 / 3, abs=0.01)
    assert row[4] is None, "sugar is unknown for the ingredients, so it must stay unknown"
    assert row[5] == pytest.approx(10 / 3, abs=0.01)
    assert json.loads(row[6]) == [{"unit": "katori", "grams": 150}]


@pytest.mark.parametrize("query", ["ഇഡ്ഡ*", "ഇഡ്ഡലി", "सांभर", "सां*", "sambar", "samb*"])
def test_search_finds_every_script(world, query):
    term = f'"{query[:-1]}"*' if query.endswith("*") else f'"{query}"'
    rows = world().execute("SELECT rowid FROM words WHERE words MATCH ?", [term]).fetchall()
    assert rows == [(1,)]


def test_indic_words_do_not_match_on_fragments(world):
    # If vowel signs split words, a bare consonant would match.
    assert world().execute("""SELECT count(*) FROM words WHERE words MATCH '"ലി"'""").fetchone() == (0,)


@pytest.mark.parametrize(
    "dish, message",
    [
        ({"ingredients": {"nope": 5}}, "unknown ingredient"),
        ({"cooked": 5000}, "cooked weight"),
        ({"servings": {"bucket": 5}}, "bad serving"),
        ({"ingredients": {"oil": 100, "grain": 30}, "cooked": 40}, "per 100 g"),
    ],
)
def test_bad_recipes_stop_the_build(world, dish, message):
    with pytest.raises(build.BuildError, match=message):
        world(dish=dish)


def test_missing_usda_food_stops_the_build(world):
    with pytest.raises(build.BuildError, match="no USDA food 'Test oil'"):
        world(foods=[GRAIN])


def test_implausible_and_incomplete_usda_foods_are_dropped(world):
    db = world(foods=[GRAIN, OIL, usda(3, "Too heavy", 400, 60, 60, 10), usda(4, "No protein", 10, None, 1, 1),
                      usda(5, "Baby mush", 50, 1, 9, 1, foodCategory={"description": "Baby Foods"})])
    assert {r[0] for r in db.execute("SELECT id FROM foods")} == {"recipe:x", "usda:1", "usda:2"}


def test_energy_falls_back_to_atwater(world):
    assert build.usda_nutrients(usda(9, "f", None, 10, 10, 10))["kcal"] == 170
    assert build.usda_nutrients(usda(9, "f", None, 10, 10, 10, more={"957": 165}))["kcal"] == 165


def test_servings_prefer_medium_and_divide_by_amount():
    f = {"foodPortions": [
        {"gramWeight": 240, "amount": 2, "modifier": "cup, sliced"},
        {"gramWeight": 220, "amount": 1, "modifier": "large"},
        {"gramWeight": 180, "amount": 1, "modifier": "medium (3\" dia)"},
        {"gramWeight": 100, "portionDescription": "Quantity not specified"},
    ]}
    assert build.usda_servings(f) == [
        {"unit": "piece", "grams": 180.0},
        {"unit": "serving", "grams": 100.0},
        {"unit": "cup", "grams": 120.0},
    ]


def test_text_rules_match_the_shared_cases():
    for case in json.loads((HERE / "text_cases.json").read_text()):
        assert normalise(case["in"]) == case["normalised"]
        assert fold_spelling(case["in"]) == case["folded"]


def test_real_recipes_use_known_ingredients_and_unique_exact_names():
    known = yaml.safe_load((HERE.parent / "ingredients.yaml").read_text())
    names = {}
    for path in (HERE.parent / "recipes").glob("*.yaml"):
        for d in yaml.safe_load(path.read_text())["dishes"]:
            assert set(d["ingredients"]) <= set(known), d["id"]
            assert set(d["servings"]) <= build.UNITS, d["id"]
            for alias in {normalise(a) for a in [d["name"], *sum(d["aliases"].values(), [])]}:
                assert names.setdefault(alias, d["id"]) == d["id"], f"{alias} is claimed by {names[alias]} and {d['id']}"


def test_servings_know_the_item_itself_and_the_usual_amount():
    portions = [
        {"portionDescription": "1 cup, mashed", "gramWeight": 225},
        {"portionDescription": "1 banana", "modifier": "10205", "gramWeight": 126},
        {"portionDescription": "1 cup", "gramWeight": 150},
        {"portionDescription": "Quantity not specified", "gramWeight": 120},
        {"portionDescription": "Guideline amount per cup of cereal", "gramWeight": 61},
    ]
    assert build.usda_servings({"description": "Banana, raw", "foodPortions": portions}) == [
        {"unit": "piece", "grams": 126},
        {"unit": "serving", "grams": 120},
        {"unit": "cup", "grams": 150},
    ]


def test_servings_leave_out_whole_melons_and_pieces_of_drinks():
    def units(*portions):
        f = {"foodPortions": [{"portionDescription": d, "gramWeight": g} for d, g in portions]}
        return [(s["unit"], s["grams"]) for s in build.usda_servings(f)]

    usual = "Quantity not specified"
    assert units(("1 medium melon", 5200), (usual, 78), ("1 slice", 325)) == [("serving", 78), ("slice", 325)]
    assert units(("1 medium pizza", 691), ("1 piece, large pizza", 119)) == [("piece", 119)]
    assert units(("1 fl oz", 30), ("1 medium", 480), ("1 cup", 240)) == [("cup", 240)]
    assert units((usual, 28), ("1 cup", 40), ("1 slice", 28)) == [("slice", 28), ("cup", 40)]


def test_dishes_are_found_under_the_names_the_app_shows(tmp_path):
    def text(lang, dishes):
        text = {"@@locale": lang, "dishName": "{id, select, " + dishes + " other{}}"}
        (tmp_path / f"app_{lang}.arb").write_text(json.dumps(text))

    text("bn", "roti{রুটি (চাপাটি)} dal{ডাল}")
    text("as", "roti{ৰুটি} dal{ডাল}")
    dishes = [
        {"id": "recipe:roti", "name": "Roti", "aliases": [("chapati", "en")]},
        {"id": "recipe:dal", "name": "Dal", "aliases": []},
    ]
    build.add_translations(tmp_path, dishes)
    assert dishes[0]["aliases"] == [("chapati", "en"), ("ৰুটি", "as"), ("রুটি", "bn"), ("চাপাটি", "bn")]
    # The same name in two languages is enough once.
    assert dishes[1]["aliases"] == [("ডাল", "as")]


def test_staples_get_names_and_reject_mistakes(tmp_path):
    def food(name):
        return {"id": name, "name": name, "dataset": "SurveyFoods", "aliases": []}

    file = tmp_path / "staples.yaml"
    dish = {"name": "Roti", "aliases": [("chapati", "en")]}
    file.write_text("'Milk, whole': {en: [milk], hi: [दूध]}")
    [milk] = build.add_staples(file, [food("Tea"), food("Milk, whole")], [dish])
    assert milk["aliases"] == [("milk", "en"), ("दूध", "hi")]
    for bad in ("'Milk, whole': {en: [chapati]}", "'No such food': {en: [x]}"):
        file.write_text(bad)
        with pytest.raises(build.BuildError):
            build.add_staples(file, [food("Milk, whole")], [dish])


def uk_book(path, *foods):
    from openpyxl import Workbook

    book = Workbook()
    book.remove(book.active)
    for sheet, columns in uk.SHEETS.items():
        table = book.create_sheet(sheet)
        table.append(["Food Code", "Food Name", *columns])
        table.append([None, None, *["CODE"] * len(columns)])
        for code, name, values in foods:
            table.append([code, name, *(values.get(c) for c in columns.values())])
    book.save(path)
    return uk.load_uk(path)


PLAIN = {"kcal": "100", "protein": "5.0", "carbs": 10, "fat": "Tr", "starch": "N", "sugar": "N"}


def test_uk_traces_are_zero_and_unknown_values_stay_unknown(tmp_path):
    [food] = uk_book(tmp_path / "uk.xlsx", ("12-1", "Test  food", {**PLAIN, "fiber": "N", "sodium_mg": "(20)"}))
    assert (food["id"], food["name"], food["fat"]) == ("uk:12-1", "Test food", 0)
    assert food["fiber"] is None and food["sugar"] is None and food["sat_fat"] is None
    assert food["sodium_mg"] == 20


def test_uk_foods_without_the_main_values_or_with_bones_are_left_out(tmp_path):
    foods = uk_book(
        tmp_path / "uk.xlsx",
        ("1-1", "No carbs known", {**PLAIN, "carbs": "N"}),
        ("1-2", "Trout, weighed with bones", PLAIN),
        ("1-3", "Yogurt, infant", PLAIN),
        ("1-4", "Good", PLAIN),
    )
    assert [f["name"] for f in foods] == ["Good"]


@pytest.mark.parametrize(
    "values, carbs, sugar",
    [
        # White sugar, boiled rice, honey and milk.
        ({"carbs": 105, "starch": 0, "sugar": 105}, 100, 100),
        ({"carbs": 31.1, "starch": 31.1, "sugar": 0}, 28.27, 0),
        ({"carbs": 76.4, "starch": 0, "sugar": 76.4, "glucose": 34.6, "fructose": 41.8}, 76.4, 76.4),
        ({"carbs": 4.6, "starch": 0, "sugar": 4.6}, 4.38, 4.38),
        ({"carbs": 21, "starch": None, "sugar": None}, 20, None),
    ],
)
def test_uk_carbs_become_grams(values, carbs, sugar):
    got = uk.by_weight({"starch": None, "sugar": None, **values})
    assert got[0] == pytest.approx(carbs, abs=0.01)
    assert got[1] == (sugar if sugar is None else pytest.approx(sugar, abs=0.01))


def british(name, **extra):
    return {
        "id": f"uk:{name}", "source": "uk", "dataset": "CoFID", "name": name, "cuisine": None, "added_fat": None,
        "servings": [], "aliases": [], "kcal": 350, "protein": 8, "carbs": 70, "fat": 1, "fiber": None,
        "sugar": None, "sat_fat": None, "sodium_mg": None, **extra,
    }


def test_the_same_food_in_two_lists_is_joined(world, tmp_path):
    (tmp_path / "staples.yaml").write_text("'Test grain': {hi: [अनाज]}")
    (tmp_path / "same.yaml").write_text("'Test grain': Grain")
    portion = {"foodPortions": [{"portionDescription": "1 cup", "gramWeight": 90}]}
    db = world(foods=[{**GRAIN, **portion}, OIL], others=[british("Grain"), british("Other")])
    rows = db.execute("SELECT id, same, servings FROM foods ORDER BY id").fetchall()
    cup = '[{"unit":"cup","grams":90.0}]'
    assert rows[1:] == [("uk:Grain", "usda:1", cup), ("uk:Other", None, "[]"), ("usda:1", "usda:1", cup), ("usda:2", None, "[]")]
    # Both are found under the everyday name.
    found = db.execute("SELECT count(*) FROM words WHERE words MATCH 'अनाज'").fetchone()
    assert found == (2,)


def test_a_wrong_pair_stops_the_build(world, tmp_path):
    (tmp_path / "same.yaml").write_text("'Test grain': Nothing")
    with pytest.raises(build.BuildError, match="no food 'Nothing'"):
        world(others=[british("Grain")])


def test_recipes_can_use_uk_foods(world, tmp_path):
    with pytest.raises(build.BuildError, match="no UK food 'Cheese'"):
        build.compile_recipe(
            {"id": "x", "cooked": 100, "ingredients": {"c": 100}}, "test", {"c": {"uk": "Cheese"}}, {}
        )


def test_foods_are_linked_to_pictures(world, tmp_path):
    (tmp_path / "links.json").write_text('{"grain": {"is": ["usda:1"], "near": ["recipe:x"]}}')
    rows = world().execute("SELECT id, picture, near FROM foods ORDER BY id").fetchall()
    assert rows == [("recipe:x", "grain", 1), ("usda:1", "grain", 0), ("usda:2", None, 0)]


def test_the_shipped_database_is_up_to_date_with_the_pairs():
    db = sqlite3.connect(HERE.parents[2] / "app/assets/food/core.sqlite")
    pairs = yaml.safe_load((HERE.parent / "same.yaml").read_text())
    joined = db.execute("SELECT same, count(*), count(DISTINCT source) FROM foods WHERE same NOT NULL GROUP BY same").fetchall()
    assert len(joined) == len(pairs) and all(row[1:] == (2, 2) for row in joined)


def test_servings_do_not_take_the_weight_of_something_else():
    def units(*portions, name="Food", **values):
        f = {"description": name, "foodPortions": [{"portionDescription": d, "gramWeight": g} for d, g in portions]}
        return {s["unit"]: s["grams"] for s in build.usda_servings({**f, **values})}

    # A cup of dry corn or of nuts in their shell is not a cup of the food.
    assert units(("1 cup, unpopped, yields", 193), ("1 cup, popped", 14)) == {"cup": 14}
    assert units(("1 cup, in shell, yields", 51), ("1 cup", 146)) == {"cup": 146}
    assert units(("1 cup, dry, yields", 760)) == {}
    assert units(("piece, cooked, excluding refuse (yield from 1 lb raw meat with refuse)", 191)) == {}
    assert units(("cup, fluid (yields 2 cups whipped)", 239)) == {"cup": 239}
    # An ounce of almonds is not one almond, and a bag is not one crisp.
    assert units(("oz (23 whole kernels)", 28.4), ("1 large single serving bag", 85)) == {}
    assert units(("1 whole fish, any size", 270), ("1 medium fillet", 135)) == {"piece": 135}
    # More or less than one spoon.
    assert units(("serving 1/2 cup", 66)) == {"cup": 132}
    assert units(("serving (3 heaping tsp)", 27)) == {"tsp": 9}
    assert units(("cup (8 fl oz)", 240), ("tbsp (1/8 cup)", 5)) == {"cup": 240, "tbsp": 5}


def test_oil_starts_with_a_spoon():
    oil = {
        "description": "Oil, mustard",
        "foodNutrients": [
            {"nutrient": {"number": n}, "amount": a} for n, a in [("203", 0), ("204", 100), ("205", 0), ("208", 884)]
        ],
        "foodPortions": [{"modifier": "cup", "gramWeight": 218}, {"modifier": "tbsp", "gramWeight": 14}],
    }
    assert [s["unit"] for s in build.usda_servings(oil)] == ["tbsp", "cup"]
