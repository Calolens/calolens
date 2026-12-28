"""Makes the app's small icon font and lib/core/icons.dart.

Icons come from Phosphor Icons (MIT licence). Get the package
@phosphor-icons/web from npm, unpack it, and run:

    pip install fonttools skia-pathops
    python3 tools/icons/build.py path/to/package/src

Add an icon by adding a line to ICONS. The right side is the name on
phosphoricons.com.

The logos of the AI providers are the drawings in tools/icons/logos. They stay
the trademarks of their owners and only show which provider is meant.
"""

import re
import sys
from pathlib import Path

import pathops
from fontTools import subset
from fontTools.pens.cu2quPen import Cu2QuPen
from fontTools.pens.transformPen import TransformPen
from fontTools.pens.ttGlyphPen import TTGlyphPen
from fontTools.svgLib.path import SVGPath
from fontTools.ttLib import TTFont

ICONS = {
    "add": "plus",
    "remove": "minus",
    "check": "check",
    "close": "x",
    "back": "arrow-left",
    "forward": "arrow-right",
    "up": "arrow-up",
    "down": "arrow-down",
    "chevronRight": "caret-right",
    "chevronLeft": "caret-left",
    "expand": "caret-down",
    "collapse": "caret-up",
    "more": "dots-three-vertical",
    "search": "magnifying-glass",
    "mic": "microphone",
    "stop": "stop",
    "play": "play",
    "keyboard": "keyboard",
    "camera": "camera",
    "photo": "image",
    "gallery": "images",
    "barcode": "barcode",
    "edit": "pencil-simple",
    "tune": "sliders-horizontal",
    "delete": "trash",
    "copy": "copy",
    "undo": "arrow-u-up-left",
    "repeat": "arrow-clockwise",
    "download": "download-simple",
    "upload": "upload-simple",
    "external": "arrow-square-out",
    "star": "star",
    "diary": "notebook",
    "trends": "chart-bar",
    "settings": "gear-six",
    "calendar": "calendar-dots",
    "sunrise": "sun-horizon",
    "sun": "sun",
    "snack": "coffee",
    "moon": "moon",
    "food": "fork-knife",
    "bowl": "bowl-food",
    "fire": "fire",
    "goal": "target",
    "scales": "scales",
    "info": "info",
    "warning": "warning",
    "idea": "lightbulb",
    "sparkle": "sparkle",
    "engine": "circuitry",
    "decide": "list-checks",
    "table": "database",
    "maths": "calculator",
    "key": "key",
    "google": "google-logo",
    "cloud": "cloud",
    "offline": "wifi-slash",
    "phone": "device-mobile",
    "lock": "lock-simple",
    "key": "key",
    "shield": "shield-check",
    "globe": "globe",
    "eye": "eye",
    "eyeOff": "eye-slash",
    "notes": "note",
    "receipt": "receipt",
    "book": "book-open",
    "speaker": "speaker-high",
    "chat": "chat-circle-text",
    "trendUp": "trend-up",
    "trendDown": "trend-down",
    "protein": "barbell",
    "carbs": "grains",
    "fat": "drop",
    "fibre": "leaf",
    "age": "cake",
    "height": "ruler",
    "server": "hard-drives",
    "translate": "translate",
    "bread": "bread",
    "grain": "bowl-food",
    "curry": "bowl-steam",
    "fish": "fish",
    "egg": "egg",
    "vegetable": "carrot",
    "nut": "acorn",
    "sweet": "cookie",
    "burger": "hamburger",
    "bodyFat": "percent",
    "body": "person",
    "steps": "sneaker-move",
    "timer": "timer",
    "bell": "bell",
    "guides": "books",
    "plan": "notepad",
    "sleep": "moon-stars",
    "pill": "pill",
    "heart": "heartbeat",
}

# The same, from the filled weight, for a thing that is switched on.
FILLED = {"starFull": "star"}

# Drawings in tools/icons/lines, and how much of the icon's square each fills.
# Four come from Lucide (ISC licence), the flatbread and the samosa are our own.
LINES = {"meat": 0.76, "milk": 0.78, "fruit": 0.77, "drink": 0.78, "flatbread": 0.75,
         "samosa": 0.78}

# Drawings in tools/icons/logos, and how much of the icon's square each fills.
# A dense mark is a little smaller, so that all look equally large.
LOGOS = {"sarvam": 0.94, "openai": 0.84, "anthropic": 0.84}


def codes_of(style: Path, prefix: str, icons: dict[str, str]) -> dict[str, int]:
    css = (style / "style.css").read_text()
    codes = {}
    for name, icon in icons.items():
        found = re.search(
            rf'\.{prefix}\.ph-{re.escape(icon)}:before {{\s*content: "\\([0-9a-f]+)"', css
        )
        if not found:
            sys.exit(f"No icon named {icon}")
        codes[name] = int(found.group(1), 16)
    return codes


def drawn(svg: Path, em: int, size: float, middle: tuple[float, float]):
    """The glyph of a drawing, [size] wide or high around [middle]."""
    path = pathops.Path()
    SVGPath(str(svg)).draw(path.getPen())
    if 'fill="none"' in svg.read_text():
        left, top, right, bottom = path.bounds
        # The same line as the other icons: 1.5 of 24.
        line = 1.5 / 24 * em * max(right - left, bottom - top) / size
        path.stroke(line, pathops.LineCap.ROUND_CAP, pathops.LineJoin.ROUND_JOIN, 4)
        path.convertConicsToQuads()
    if "evenodd" in svg.read_text():
        path.fillType = pathops.FillType.EVEN_ODD
    path.simplify(fix_winding=True)
    left, top, right, bottom = path.bounds
    scale = size / max(right - left, bottom - top)
    pen = TTGlyphPen(None)
    x, y = middle
    # In a font up is up, in a drawing up is down.
    path.draw(
        TransformPen(
            Cu2QuPen(pen, max_err=1, reverse_direction=True),
            (
                scale,
                0,
                0,
                -scale,
                x - scale * (left + right) / 2,
                y + scale * (top + bottom) / 2,
            ),
        )
    )
    return pen.glyph()


# Point the other way where text runs from right to left.
TURNS = {"back", "forward", "chevronRight", "chevronLeft", "external"}


def main(source: Path) -> None:
    app = Path(__file__).parents[2] / "app"
    codes = codes_of(source / "regular", "ph", ICONS)
    options = subset.Options(layout_features=[], notdef_outline=True)
    font = subset.load_font(str(source / "regular/Phosphor.ttf"), options)
    chosen = subset.Subsetter(options)
    chosen.populate(unicodes=codes.values())
    chosen.subset(font)

    # Both weights use the same numbers, so the filled ones get new numbers.
    filled = TTFont(source / "fill/Phosphor-Fill.ttf")
    assert filled["head"].unitsPerEm == font["head"].unitsPerEm
    glyphs, widths = font["glyf"], font["hmtx"]
    for i, (name, code) in enumerate(
        codes_of(source / "fill", "ph-fill", FILLED).items()
    ):
        old = filled.getBestCmap()[code]
        glyphs[name] = filled["glyf"][old]
        widths[name] = filled["hmtx"][old]
        codes[name] = 0xF000 + i
        for table in font["cmap"].tables:
            if table.isUnicode():
                table.cmap[codes[name]] = name
    em = font["head"].unitsPerEm
    whole = glyphs[font.getBestCmap()[codes["goal"]]]
    middle = ((whole.xMin + whole.xMax) / 2, (whole.yMin + whole.yMax) / 2)
    drawings = [("logos", n, s) for n, s in LOGOS.items()]
    drawings += [("lines", n, s) for n, s in LINES.items()]
    for i, (folder, name, part) in enumerate(drawings):
        svg = Path(__file__).parent / folder / f"{name}.svg"
        glyphs[name] = drawn(svg, em, em * part, middle)
        glyphs[name].recalcBounds(glyphs)
        widths[name] = (em, glyphs[name].xMin)
        codes[name] = 0xF100 + i
        for table in font["cmap"].tables:
            if table.isUnicode():
                table.cmap[codes[name]] = name
    font["maxp"].numGlyphs = len(font.getGlyphOrder())
    subset.save_font(font, str(app / "assets/fonts/CaloLensIcons.ttf"), options)

    lines = [
        "// Made by tools/icons/build.py. Do not edit.",
        "import 'package:flutter/widgets.dart';",
        "",
        "/// The app's icons: one thin line, about 1.5 px at 24 px. See DESIGN.md.",
        "abstract final class AppIcons {",
        "  static const _font = 'CaloLensIcons';",
        "",
    ]
    for name, code in codes.items():
        turns = ", matchTextDirection: true" if name in TURNS else ""
        lines.append(
            f"  static const {name} = IconData(0x{code:x}, fontFamily: _font{turns});"
        )
    lines += ["}", ""]
    (app / "lib/core/icons.dart").write_text("\n".join(lines))


main(Path(sys.argv[1]))
