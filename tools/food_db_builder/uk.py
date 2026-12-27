"""Reads the UK food data: McCance and Widdowson's Composition of Foods
Integrated Dataset (CoFID) 2021, under the Open Government Licence v3.0.

"Tr" is a trace and counts as 0. "N" means that the food has some, but nobody
knows how much, so it stays unknown and is never read as 0.
"""

import re

SHEETS = {
    "1.3 Proximates": {
        "Protein (g)": "protein",
        "Fat (g)": "fat",
        "Carbohydrate (g)": "carbs",
        "Energy (kcal) (kcal)": "kcal",
        "Starch (g)": "starch",
        "Total sugars (g)": "sugar",
        "Glucose (g)": "glucose",
        "Galactose (g)": "galactose",
        "Fructose (g)": "fructose",
        "AOAC fibre (g)": "fiber",
        "Satd FA /100g fd (g)": "sat_fat",
    },
    "1.4 Inorganics": {"Sodium (mg)": "sodium_mg"},
}

# With skin, bones or stones that nobody eats, the numbers are too low for what
# is on the plate. Each of these foods is in the list without them too.
SKIP = re.compile(r"\bweighed (with|whole|as)\b|\binfant\b", re.I)


def number(cell):
    """The value of a cell, or None when it is unknown."""
    text = str(cell if cell is not None else "").strip()
    if text.lower() == "tr":
        return 0.0
    try:
        # Brackets mark an estimate.
        return max(0.0, float(text.strip("()[]")))
    except ValueError:
        return None


def by_weight(v):
    """Carbs and sugar in grams.

    The UK counts them as the simple sugars they turn into, so that 100 g of
    sugar has 105 g of carbs and 100 g of starch 110 g. The app compares them
    with foods from other lists, which give the weight.
    """
    simple = [v.get(k) for k in ("glucose", "galactose", "fructose")]
    sugar = v["sugar"]
    if sugar is not None:
        single = min(sugar, sum(s or 0 for s in simple))
        # The rest is sucrose, lactose and maltose. Without the details, all.
        sugar = single + (sugar - single) / 1.05
    starch = v["starch"]
    carbs = v["carbs"]
    if carbs and starch is not None and sugar is not None:
        rest = max(0.0, carbs - starch - v["sugar"])
        carbs = starch / 1.10 + sugar + rest / 1.05
    elif carbs:
        carbs = min(carbs / 1.05, 100.0)
    return carbs, sugar


def servings(name):
    """Only for what is eaten from a bowl. The list itself has no measures."""
    if re.match(r"(Curry|Dahl?|Bhaji|Raita)\b", name) and "powder" not in name and "paste" not in name and "leaves" not in name:
        return [{"unit": "katori", "grams": 150}]
    return []


def load_uk(path):
    from openpyxl import load_workbook

    book = load_workbook(path, read_only=True, data_only=True)
    rows = {}
    for sheet, columns in SHEETS.items():
        table = book[sheet].iter_rows(values_only=True)
        head = [str(c).strip() for c in next(table)]
        missing = columns.keys() - set(head)
        if missing:
            raise ValueError(f"{sheet}: no column {', '.join(sorted(missing))}")
        at = {head.index(title): name for title, name in columns.items()}
        for row in table:
            # Two more lines of headings have no code.
            if not re.fullmatch(r"\d+-\d+", str(row[0] or "").strip()):
                continue
            food = rows.setdefault(row[0].strip(), {"name": " ".join(str(row[1]).split())})
            food |= {name: number(row[i]) for i, name in at.items()}
    foods = []
    for code, v in rows.items():
        if SKIP.search(v["name"]) or any(v.get(k) is None for k in ("kcal", "protein", "carbs", "fat")):
            continue
        carbs, sugar = by_weight(v)
        foods.append(
            {
                "id": f"uk:{code}",
                "source": "uk",
                "dataset": "CoFID",
                "name": v["name"],
                "cuisine": None,
                "added_fat": None,
                "servings": servings(v["name"]),
                "aliases": [],
                "kcal": v["kcal"],
                "protein": v["protein"],
                "carbs": carbs,
                "fat": v["fat"],
                "fiber": v["fiber"],
                "sugar": sugar,
                "sat_fat": v["sat_fat"],
                "sodium_mg": v.get("sodium_mg"),
            }
        )
    return foods
