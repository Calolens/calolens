"""Text normalisation shared with packages/food_core/lib/src/matching.dart.

Both sides are tested against tests/text_cases.json. Change them together.
"""

import re
import unicodedata


def normalise(s: str) -> str:
    s = re.sub("[\u200b-\u200d\ufeff]", "", s.lower())
    s = "".join(c if unicodedata.category(c)[0] in "LMN" else " " for c in s)
    return " ".join(s.split())


def fold_spelling(s: str) -> str:
    s = normalise(s)
    for pattern, repl in (("aa+", "a"), ("ee+", "i"), ("oo+", "u")):
        s = re.sub(pattern, repl, s)
    s = re.sub("([bdgjkt])h", r"\1", s)
    s = s.replace("zh", "l").replace("w", "v")
    return re.sub(r"([a-z])\1", r"\1", s)
