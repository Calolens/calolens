#!/usr/bin/env python3
"""Downloads and unzips the USDA FoodData Central files that build.py reads.

    python3 sources/fetch.py downloads

The files are listed at https://fdc.nal.usda.gov/download-datasets.html and are
in the public domain (CC0). Each checksum is written to SHA256SUMS, or checked
against it when that file already lists the download.
"""

import hashlib
import pathlib
import sys
import urllib.request
import zipfile

BASE = "https://fdc.nal.usda.gov/fdc-datasets/"
FILES = [
    "FoodData_Central_sr_legacy_food_json_2018-04.zip",
    "FoodData_Central_foundation_food_json_2025-12-18.zip",
    "FoodData_Central_survey_food_json_2024-10-31.zip",
]
SUMS = pathlib.Path(__file__).with_name("SHA256SUMS")


def main(out):
    out = pathlib.Path(out)
    out.mkdir(parents=True, exist_ok=True)
    known = {}
    if SUMS.exists():
        known = {n: h for h, n in (l.split() for l in SUMS.read_text().splitlines())}
    for name in FILES:
        path = out / name
        if not path.exists():
            part = path.with_suffix(".part")
            urllib.request.urlretrieve(BASE + name, part)
            part.rename(path)
        digest = hashlib.sha256(path.read_bytes()).hexdigest()
        if known.setdefault(name, digest) != digest:
            sys.exit(f"{name} does not match SHA256SUMS")
        with zipfile.ZipFile(path) as z:
            for member in z.infolist():
                # Only plain file names, so an archive cannot write elsewhere.
                if member.filename.endswith(".json"):
                    target = out / pathlib.PurePosixPath(member.filename).name
                    target.write_bytes(z.read(member))
        print(name, digest)
    SUMS.write_text("".join(f"{h}  {n}\n" for n, h in sorted(known.items())))


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
