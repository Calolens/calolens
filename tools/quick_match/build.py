#!/usr/bin/env python3
"""Computes the text vectors that Quick match compares photos with.

    python3 build.py --foods ../../app/assets/food/core.sqlite \
        --model downloads --out ../../app/assets/quick_match

downloads/ holds text_model.onnx and tokenizer.json from
https://huggingface.co/onnx-community/siglip2-base-patch16-224-ONNX
The photo half of the same model (SigLIP 2, Apache-2.0) runs on the phone.
"""

import argparse
import json
import pathlib
import re
import sqlite3
import sys

import numpy as np
import onnxruntime
import yaml
from tokenizers import Tokenizer

HERE = pathlib.Path(__file__).parent
PROMPTS = [
    "This is a photo of {}.",
    "a photo of {}, a type of food.",
    "a plate of {}",
    "homemade {}, indian food",
]
PLAIN = ["This is a photo of {}."]
LENGTH = 64


class TextEncoder:
    def __init__(self, folder):
        self.tokens = Tokenizer.from_file(str(folder / "tokenizer.json"))
        self.tokens.enable_truncation(LENGTH)
        self.tokens.enable_padding(length=LENGTH, pad_id=0, pad_token="<pad>")
        self.net = onnxruntime.InferenceSession(str(folder / "text_model.onnx"))

    def __call__(self, texts):
        # The model was trained on lower-case text.
        ids = [e.ids for e in self.tokens.encode_batch([t.lower() for t in texts])]
        v = self.net.run(["pooler_output"], {"input_ids": np.array(ids, np.int64)})[0]
        return v / np.linalg.norm(v, axis=1, keepdims=True)


def mean(v):
    m = v.mean(axis=0)
    return m / np.linalg.norm(m)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--foods", required=True)
    p.add_argument("--model", type=pathlib.Path, required=True)
    p.add_argument("--out", type=pathlib.Path, required=True)
    a = p.parse_args()
    db = sqlite3.connect(f"file:{a.foods}?mode=ro", uri=True)
    entries = []  # (food id or None, [names])
    for rowid, food, name in db.execute(
        "SELECT rowid, id, name FROM foods WHERE source = 'recipe' ORDER BY id"
    ).fetchall():
        aliases = [
            r[0]
            for r in db.execute(
                "SELECT alias FROM aliases WHERE food = ? AND lang = 'en'", (rowid,)
            )
        ]
        # "Roti (chapati)" is two names for one dish.
        names = [re.sub(r"\s*\(.*?\)", "", name)] + aliases[:3]
        entries.append((food, names))
    for label, description in yaml.safe_load((HERE / "foods.yaml").read_text()).items():
        row = db.execute(
            "SELECT id FROM foods WHERE source = 'usda' AND name = ?", (description,)
        ).fetchone()
        if row is None:
            sys.exit(f"No USDA food {description!r}")
        entries.append((row[0], [label]))
    for label in (HERE / "not_food.txt").read_text().splitlines():
        entries.append((None, [label]))

    encode = TextEncoder(a.model)
    vectors = []
    for food, names in entries:
        prompts = PLAIN if food is None else PROMPTS
        vectors.append(mean(encode([q.format(n) for n in names for q in prompts])))
    a.out.mkdir(parents=True, exist_ok=True)
    np.stack(vectors).astype("<f4").tofile(a.out / "vectors.bin")
    (a.out / "foods.json").write_text(json.dumps([e[0] for e in entries], indent=0) + "\n")
    print(f"{len(entries)} vectors of {vectors[0].size}")


if __name__ == "__main__":
    main()
