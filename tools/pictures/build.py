"""Builds what the app downloads as pictures of foods.

    python3 build.py               writes the packs again
    python3 build.py --add LIST    adds or replaces pictures first
    python3 build.py --check       fails when something is missing or old

pictures/catalog.json names every picture: what it shows, its file, who made it
and under which licence. The files are in pictures/v2/large. From these the tool
writes

    pictures/v2/index.json         what there is
    pictures/v2/small-HASH.bin     all small versions behind each other
    app/assets/pictures            the small ones of our dishes, for a phone
                                   that was never online

A phone gets all small pictures at once, so nobody learns from it which food
somebody eats. File names have the hash of their content. A changed picture has
another name, so no server in between can hand out an old one.

LIST is a JSON file: {key: {"path", "name", "author", "licence", "page", ...}}.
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
CATALOG = ROOT / "pictures" / "catalog.json"
OUT = ROOT / "pictures" / "v2"
LARGE = OUT / "large"
ASSETS = ROOT / "app" / "assets" / "pictures"
SMALL_SIZE = 96
LONGEST = 600
# The app shows a picture at about 450 pixels. All of them have to stay small,
# because jsDelivr serves a repository only up to a certain size.
NEW_LONGEST = 480
SMALL_ENOUGH = 12_000
MOST_PACK = 10_000_000
MOST_LARGE = 500_000
LICENCES = re.compile(r"(CC0|Public domain|CC BY(-SA)? \d)")
FIELDS = ("name", "file", "author", "licence", "page")


def as_json(value, **options):
    return json.dumps(value, ensure_ascii=False, **options) + "\n"


def read_catalog():
    return json.loads(CATALOG.read_text("utf-8")) if CATALOG.exists() else {}


def dish_ids():
    text = "\n".join(
        p.read_text("utf-8")
        for p in (ROOT / "tools/food_db_builder/recipes").glob("*.yaml")
    )
    return set(re.findall(r"\bid: *([a-z0-9_]+)", text))


def clean(data):
    """A small JPEG without camera data. One that is small enough already stays
    as it is, because saving it again would blur it."""
    image = Image.open(io.BytesIO(data))
    if (
        image.format == "JPEG"
        and max(image.size) <= NEW_LONGEST
        and not image.getexif()
        and len(data) <= SMALL_ENOUGH
    ):
        return data
    image = ImageOps.exif_transpose(image)
    if image.mode in ("RGBA", "LA", "P"):
        image = image.convert("RGBA")
        image = Image.alpha_composite(Image.new("RGBA", image.size, "white"), image)
    image = image.convert("RGB")
    image.thumbnail((NEW_LONGEST, NEW_LONGEST), Image.LANCZOS)
    out = io.BytesIO()
    image.save(out, "JPEG", quality=72, optimize=True, progressive=True)
    return out.getvalue()


def add(catalog, listed):
    LARGE.mkdir(parents=True, exist_ok=True)
    for key, entry in listed.items():
        entry = dict(entry)
        data = clean(Path(entry.pop("path")).read_bytes())
        name = hashlib.sha256(data).hexdigest()[:16] + ".jpg"
        (LARGE / name).write_bytes(data)
        catalog[key] = {**entry, "file": name}


def problems(catalog):
    """What is wrong with the pictures, in words."""
    files = {p.name for p in LARGE.iterdir()} if LARGE.exists() else set()
    for key, entry in catalog.items():
        for field in FIELDS:
            if not entry.get(field):
                yield f"{key}: {field} is missing"
        if not LICENCES.match(entry.get("licence", "")):
            yield f"{key}: the licence {entry.get('licence')} is not on the list"
        if not entry.get("page", "").startswith("https://commons.wikimedia.org/"):
            yield f"{key}: the page is not on Wikimedia Commons"
        if entry.get("file") not in files:
            yield f"{key}: pictures/v2/large/{entry.get('file')} is missing"
    for name in sorted(files):
        data = (LARGE / name).read_bytes()
        if name.split(".")[0] != hashlib.sha256(data).hexdigest()[:16]:
            yield f"{name}: the name is not the hash of the content"
        image = Image.open(io.BytesIO(data))
        if image.format != "JPEG" or max(image.size) > LONGEST:
            yield f"{name}: must be a JPEG of at most {LONGEST} pixels"
        if len(data) > MOST_LARGE:
            yield f"{name}: has {len(data)} bytes. The app takes {MOST_LARGE}"
        if image.getexif():
            yield f"{name}: remove the camera data"
    for name in sorted(files - {e.get("file") for e in catalog.values()}):
        yield f"{name}: pictures/catalog.json does not name it"


def small(data):
    image = Image.open(io.BytesIO(data)).convert("RGB")
    out = io.BytesIO()
    ImageOps.fit(image, (SMALL_SIZE, SMALL_SIZE), Image.LANCZOS).save(
        out, "JPEG", quality=62, optimize=True
    )
    return out.getvalue()


def pack(catalog, name=None):
    """The index and the small pictures. Keys can share a picture."""
    body, places, entries = bytearray(), {}, {}
    for key, entry in sorted(catalog.items()):
        file = entry["file"]
        data = (LARGE / file).read_bytes()
        if file not in places:
            one = small(data)
            places[file] = {"at": len(body), "length": len(one)}
            body += one
        entries[key] = {
            "name": entry["name"],
            **places[file],
            "file": file,
            "size": len(data),
            **{k: entry[k] for k in ("author", "licence", "page")},
        }
    sha = hashlib.sha256(body).hexdigest()
    index = {
        "format": 2,
        "sha256": sha,
        "size": len(body),
        "file": name or f"small-{sha[:16]}.bin",
        "pictures": entries,
    }
    return index, bytes(body)


def described(catalog):
    """What the index has to say, whatever version of Pillow made the pack."""
    return {
        k: (e["name"], e["file"], e["author"], e["licence"], e["page"])
        for k, e in catalog.items()
    }


def check(catalog, dishes):
    """Another version of Pillow writes other bytes, so only the content and
    the hash inside the index count."""
    for index_file, wanted in (
        (OUT / "index.json", catalog),
        (ASSETS / "small.json", dishes),
    ):
        where = index_file.relative_to(ROOT)
        if not index_file.exists():
            yield f"{where} is missing. Run build.py."
            continue
        index = json.loads(index_file.read_text("utf-8"))
        body = index_file.parent / index["file"]
        if described(index["pictures"]) != described(wanted):
            yield f"{where} is old. Run build.py."
        if not body.exists() or (
            hashlib.sha256(body.read_bytes()).hexdigest() != index["sha256"]
        ):
            yield f"{body.relative_to(ROOT)} does not fit its index. Run build.py."


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--add", type=Path)
    args = parser.parse_args()

    catalog = read_catalog()
    if args.add:
        add(catalog, json.loads(args.add.read_text("utf-8")))
        used = {e["file"] for e in catalog.values()}
        for old in LARGE.iterdir():
            if old.name not in used:
                old.unlink()
        CATALOG.write_text(as_json(dict(sorted(catalog.items())), indent=1), "utf-8")
    dishes = {k: v for k, v in catalog.items() if k in dish_ids()}
    wrong = list(problems(catalog))
    if args.check and not wrong:
        wrong = list(check(catalog, dishes))
    if wrong:
        sys.exit("\n".join(wrong))
    if not args.check:
        index, body = pack(catalog)
        if len(body) > MOST_PACK:
            sys.exit(f"The pack has {len(body)} bytes. The app takes {MOST_PACK}.")
        for old in OUT.glob("small-*.bin"):
            old.unlink()
        (OUT / index["file"]).write_bytes(body)
        (OUT / "index.json").write_text(as_json(index, separators=(",", ":")), "utf-8")
        index, body = pack(dishes, "small.bin")
        ASSETS.mkdir(parents=True, exist_ok=True)
        (ASSETS / "small.bin").write_bytes(body)
        (ASSETS / "small.json").write_text(as_json(index, separators=(",", ":")), "utf-8")
    files = {e["file"] for e in catalog.values()}
    total = sum((LARGE / f).stat().st_size for f in files)
    print(f"{len(catalog)} foods, {len(files)} pictures, {total} bytes")


if __name__ == "__main__":
    main()
