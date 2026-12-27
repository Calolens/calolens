"""Writes app/lib/core/dates.dart: month and day names for the languages that
Flutter has none for. The names come from the CLDR package cldr-dates-full,
except those for Manipuri in Meetei Mayek, which CLDR does not have.

    npm pack cldr-dates-full && tar xf cldr-dates-full-*.tgz
    python3 dates.py package
"""

import json
import sys
from pathlib import Path

HERE = Path(__file__).parent
LANGUAGES = {
    "brx": "brx",
    "doi": "doi",
    "kok": "kok",
    "ks": "ks",
    "mai": "mai",
    "sa": "sa",
    "sat": "sat",
    "sd": "sd-Deva",
}
DAYS = ("sun", "mon", "tue", "wed", "thu", "fri", "sat")
# Gaps and slips in CLDR.
BETTER = {("ks", "SHORTWEEKDAYS", 2): "بۆموار"}


def names(folder: Path, code: str) -> dict[str, list[str]]:
    file = folder / "main" / code / "ca-gregorian.json"
    data = json.loads(file.read_text())["main"][code]["dates"]
    data = data["calendars"]["gregorian"]

    def months(form: str, width: str) -> list[str]:
        found = data["months"][form][width]
        return [found[str(i)] for i in range(1, 13)]

    def days(form: str, width: str) -> list[str]:
        return [data["days"][form][width][d] for d in DAYS]

    parts = data["dayPeriods"]["format"]["abbreviated"]
    return {
        "MONTHS": months("format", "wide"),
        "STANDALONEMONTHS": months("stand-alone", "wide"),
        "SHORTMONTHS": months("format", "abbreviated"),
        "STANDALONESHORTMONTHS": months("stand-alone", "abbreviated"),
        "WEEKDAYS": days("format", "wide"),
        "STANDALONEWEEKDAYS": days("stand-alone", "wide"),
        "SHORTWEEKDAYS": days("format", "abbreviated"),
        "STANDALONESHORTWEEKDAYS": days("stand-alone", "abbreviated"),
        "NARROWWEEKDAYS": days("format", "narrow"),
        "STANDALONENARROWWEEKDAYS": days("stand-alone", "narrow"),
        "AMPMS": [parts["am"], parts["pm"]],
    }


def main(folder: Path) -> None:
    found = {code: names(folder, cldr) for code, cldr in LANGUAGES.items()}
    for (code, field, at), name in BETTER.items():
        found[code][field][at] = found[code]["STANDALONE" + field][at] = name
    own = json.loads((HERE / "dates_mni.json").read_text())
    found["mni"] = {
        prefix + field: own[key]
        for field, key in {
            "MONTHS": "months",
            "SHORTMONTHS": "shortMonths",
            "WEEKDAYS": "weekdays",
            "SHORTWEEKDAYS": "shortWeekdays",
            "NARROWWEEKDAYS": "narrowWeekdays",
        }.items()
        for prefix in ("", "STANDALONE")
    }
    text = json.dumps(dict(sorted(found.items())), ensure_ascii=False, indent=2)
    text = text.replace('"', "'") if "'" not in text else text
    out = HERE.parents[1] / "app/lib/core/dates.dart"
    out.write_text(
        "// Made by tools/l10n/dates.py. Do not edit.\n"
        "// ignore_for_file: prefer_single_quotes\n\n"
        "/// Names of months and days for the languages that Flutter has none for,\n"
        "/// from the Unicode CLDR.\n"
        f"const dateNames = <String, Map<String, List<String>>>{text};\n"
    )


main(Path(sys.argv[1]))
