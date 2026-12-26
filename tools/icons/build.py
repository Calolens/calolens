"""Makes the app's small icon font and lib/core/icons.dart.

Icons come from Phosphor Icons (MIT licence). Get the package
@phosphor-icons/web from npm, unpack it, and run:

    pip install fonttools
    python3 tools/icons/build.py path/to/package/src

Add an icon by adding a line to ICONS. The right side is the name on
phosphoricons.com.
"""

import re
import sys
from pathlib import Path

from fontTools import subset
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
    "calendar": "calendar-blank",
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
}

# The same, from the filled weight, for a thing that is switched on.
FILLED = {"starFull": "star"}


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
        lines.append(f"  static const {name} = IconData(0x{code:x}, fontFamily: _font);")
    lines += ["}", ""]
    (app / "lib/core/icons.dart").write_text("\n".join(lines))


main(Path(sys.argv[1]))
