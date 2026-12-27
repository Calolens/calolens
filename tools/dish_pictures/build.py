"""Packs the pictures of dishes for the app.

    python3 build.py            writes both packs
    python3 build.py --check    fails when they do not match the pictures

Reads pictures/dishes/*.jpg and pictures/credits.json. Writes pictures/v1, which
phones download from GitHub, and app/assets/dishes, the small copies inside the
app. A pack is an index and one file with all pictures behind each other, so
that a phone asks for all of them at once and nobody learns which one it needs.
"""

import argparse
import hashlib
import io
import json
import re
import sys
from pathlib import Path

from PIL import Image, ImageOps

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "pictures"
SHARP = SOURCE / "v1"
SMALL = ROOT / "app" / "assets" / "dishes"
SMALL_SIZE = 96
LONGEST = 600
MOST_BYTES = 10_000_000
LICENCES = ("CC0", "Public domain", "CC BY ", "CC BY-SA ")


def dish_ids():
    text = "\n".join(
        p.read_text("utf-8")
        for p in (ROOT / "tools/food_db_builder/recipes").glob("*.yaml")
    )
    return set(re.findall(r"\bid: *([a-z0-9_]+)", text))


def small(data):
    image = Image.open(io.BytesIO(data)).convert("RGB")
    out = io.BytesIO()
    ImageOps.fit(image, (SMALL_SIZE, SMALL_SIZE), Image.LANCZOS).save(
        out, "JPEG", quality=62, optimize=True
    )
    return out.getvalue()


def problems(credits, pictures, dishes):
    """What is wrong with the pictures, in words."""
    for dish, credit in credits.items():
        if dish not in dishes:
            yield f"{dish}: there is no such recipe"
        if "same" in credit:
            if "same" in credits.get(credit["same"], {"same": 1}):
                yield f"{dish}: points to {credit['same']}, which has no picture"
            continue
        if dish not in pictures:
            yield f"{dish}: pictures/dishes/{dish}.jpg is missing"
        for field in ("title", "author", "licence", "page"):
            if not credit.get(field):
                yield f"{dish}: {field} is missing"
        if not credit.get("licence", "").startswith(LICENCES):
            yield f"{dish}: the licence {credit.get('licence')} is not on the list"
        if credit.get("licence", "").startswith("CC BY") and not credit.get("licence_url"):
            yield f"{dish}: licence_url is missing"
    for dish in pictures.keys() - credits.keys():
        yield f"{dish}: pictures/credits.json does not name its photographer"
    for dish, data in pictures.items():
        image = Image.open(io.BytesIO(data))
        if image.format != "JPEG" or max(image.size) > LONGEST:
            yield f"{dish}: must be a JPEG of at most {LONGEST} pixels"
        if image.getexif():
            yield f"{dish}: remove the camera data"


def pack(credits, pictures):
    """The index and the pictures behind each other."""
    body, entries = bytearray(), {}
    for dish in sorted(pictures):
        entries[dish] = {
            "at": len(body),
            "length": len(pictures[dish]),
            **{k: v for k, v in credits[dish].items()},
        }
        body += pictures[dish]
    for dish, credit in credits.items():
        if "same" in credit:
            entries[dish] = entries[credit["same"]]
    index = {
        "format": 1,
        "size": len(body),
        "sha256": hashlib.sha256(body).hexdigest(),
        "pictures": dict(sorted(entries.items())),
    }
    text = json.dumps(index, ensure_ascii=False, separators=(",", ":")) + "\n"
    return text.encode(), bytes(body)


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--check", action="store_true")
    check = parser.parse_args().check

    credits = json.loads((SOURCE / "credits.json").read_text("utf-8"))
    pictures = {p.stem: p.read_bytes() for p in (SOURCE / "dishes").glob("*.jpg")}
    wrong = list(problems(credits, pictures, dish_ids()))

    index, body = pack(credits, pictures)
    if len(body) > MOST_BYTES:
        wrong.append(f"The pack has {len(body)} bytes. The app takes {MOST_BYTES}.")
    if check:
        for file, data in ((SHARP / "index.json", index), (SHARP / "dishes.bin", body)):
            if not file.exists() or file.read_bytes() != data:
                wrong.append(f"{file.relative_to(ROOT)} is old. Run build.py.")
        # Another version of Pillow writes other bytes, so only the names count.
        listed = json.loads((SMALL / "index.json").read_text("utf-8"))["pictures"]
        if listed.keys() != credits.keys():
            wrong.append("app/assets/dishes is old. Run build.py.")
    if wrong:
        sys.exit("\n".join(wrong))
    if not check:
        small_index, small_body = pack(credits, {k: small(v) for k, v in pictures.items()})
        for folder, i, b in ((SHARP, index, body), (SMALL, small_index, small_body)):
            folder.mkdir(parents=True, exist_ok=True)
            (folder / "index.json").write_bytes(i)
            (folder / "dishes.bin").write_bytes(b)
    print(f"{len(credits)} dishes, {len(pictures)} pictures, {len(body)} bytes")


if __name__ == "__main__":
    main()
