"""Makes the small pictures of our own dishes and lib/core/dishes.dart.

pictures.yaml lists one picture for each dish: the file on Wikimedia Commons,
its author and licence, and the square to cut out. To add or change one, edit
that file and run:

    pip install pillow pyyaml
    python3 tools/dish_pictures/build.py

Only pictures under CC0, public domain, CC BY or CC BY-SA may be used. The app
names the author, licence and source of each one, as those licences ask.
Downloads stay in tools/dish_pictures/downloads, which git ignores.
"""

import io
import re
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

import yaml
from PIL import Image, ImageOps

HERE = Path(__file__).parent
APP = HERE.parent.parent / "app"
SIZE = 280
AGENT = {"User-Agent": "dish-picture-build/1.0"}
FREE = re.compile(r"^(CC0|Public domain|CC BY(-SA)? \d\.\d.*)$")


def fetch(name: str) -> bytes:
    kept = HERE / "downloads" / re.sub(r"[^\w.-]", "_", name)
    if kept.exists():
        return kept.read_bytes()
    url = "https://commons.wikimedia.org/wiki/Special:FilePath/" + urllib.parse.quote(name)
    for _ in range(30):
        try:
            request = urllib.request.Request(url + "?width=960", headers=AGENT)
            data = urllib.request.urlopen(request, timeout=60).read()
            break
        except urllib.error.HTTPError as e:
            if e.code != 429:
                raise
            time.sleep(int(e.headers.get("retry-after") or 5) + 2)
    else:
        raise SystemExit(f"{name}: the server is still busy")
    kept.parent.mkdir(exist_ok=True)
    kept.write_bytes(data)
    time.sleep(1)
    return data


def cut(data: bytes, x: float, y: float, size: float) -> Image.Image:
    """A square around (x, y), as wide as `size` of the shorter side."""
    image = ImageOps.exif_transpose(Image.open(io.BytesIO(data))).convert("RGB")
    side = round(min(image.size) * size)
    left = min(max(round(image.width * x - side / 2), 0), image.width - side)
    top = min(max(round(image.height * y - side / 2), 0), image.height - side)
    return image.crop((left, top, left + side, top + side)).resize((SIZE, SIZE), Image.LANCZOS)


def dart(value: str | None) -> str:
    if value is None:
        return "null"
    return "'" + value.replace("\\", "\\\\").replace("'", "\\'").replace("$", "\\$") + "'"


def main() -> None:
    dishes = yaml.safe_load((HERE / "pictures.yaml").read_text(encoding="utf8"))
    out = APP / "assets" / "dishes"
    out.mkdir(exist_ok=True)
    rows, made = [], set()
    for slug, d in sorted(dishes.items(), key=lambda e: e[1]["dish"].lower()):
        if not FREE.match(d["licence"]):
            raise SystemExit(f"{slug}: {d['licence']} is not a licence we use")
        file = d.get("same_as", slug)
        if file == slug:
            x, y, size = d.get("cut", [0.5, 0.5, 1])
            cut(fetch(d["file"]), x, y, size).save(out / f"{slug}.webp", quality=80, method=6)
        made.add(file)
        page = "https://commons.wikimedia.org/wiki/File:" + urllib.parse.quote(d["file"].replace(" ", "_"))
        values = [d["dish"], file, d["author"], d["licence"], d.get("licence_url"), page]
        rows.append(f"  {dart(slug)}: DishPicture({', '.join(map(dart, values))}),")
    for old in out.glob("*.webp"):
        if old.stem not in made:
            old.unlink()
    (APP / "lib" / "core" / "dishes.dart").write_text(
        "// Made by tools/dish_pictures/build.py. Do not edit.\n\n"
        "/// A picture of one of our own dishes, and who made it.\n"
        "class DishPicture {\n"
        "  const DishPicture(this.dish, this.file, this.author, this.licence, this.licenceUrl, this.page);\n\n"
        "  final String dish, file, author, licence, page;\n"
        "  final String? licenceUrl;\n"
        "}\n\n"
        "/// By the id of the recipe, in the order of the alphabet.\n"
        "const dishPictures = <String, DishPicture>{\n" + "\n".join(rows) + "\n};\n",
        encoding="utf8",
    )
    print(len(rows), "dishes,", sum(f.stat().st_size for f in out.glob("*.webp")) // 1024, "KB")


if __name__ == "__main__":
    main()
