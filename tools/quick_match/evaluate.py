#!/usr/bin/env python3
"""Reports how often the right dish is among the suggestions.

    python3 evaluate.py PHOTOS --model downloads --vectors ../../app/assets/quick_match

Photos are named `<label>_<number>.jpg`. LABELS says which dishes count as
right for each label.
"""

import argparse
import collections
import json
import pathlib

import numpy as np
from ai_edge_litert.interpreter import Interpreter
from PIL import Image

LABELS = {
    "biryani": ["biryani"],
    "cholebhature": ["chole", "poori"],
    "dal": ["dal", "sambar"],
    "dhokla": ["dhokla"],
    "dosa": ["dosa"],
    "naan": ["naan"],
    "pakora": ["pakora"],
    "paneer": ["paneer"],
    "pavbhaji": ["pav_bhaji"],
}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("photos", type=pathlib.Path)
    p.add_argument("--model", type=pathlib.Path, required=True)
    p.add_argument("--vectors", type=pathlib.Path, required=True)
    p.add_argument("--limit", type=int, default=8)
    a = p.parse_args()
    foods = json.loads((a.vectors / "foods.json").read_text())
    vectors = np.fromfile(a.vectors / "vectors.bin", "<f4").reshape(len(foods), -1)
    net = Interpreter(str(a.model / "siglip2_base_224_fp16.tflite"), num_threads=4)
    net.allocate_tensors()
    i, o = net.get_input_details()[0]["index"], net.get_output_details()[0]["index"]
    top = collections.Counter()
    total = 0
    for label, right in LABELS.items():
        hit = [0, 0]
        files = sorted(a.photos.glob(f"{label}_*.jpg"))[: a.limit]
        for f in files:
            image = Image.open(f).convert("RGB").resize((224, 224), Image.BILINEAR)
            x = np.asarray(image, np.float32) / 127.5 - 1
            net.set_tensor(i, x.transpose(2, 0, 1)[None])
            net.invoke()
            order = np.argsort(-(vectors @ net.get_tensor(o)[0]))
            ranked = [foods[k] for k in order if foods[k]][:5]
            ok = [any(r in food for r in right) for food in ranked]
            hit[0] += ok[0]
            hit[1] += any(ok)
            if not any(ok):
                print(" ", f.name, ranked, "not food" if foods[order[0]] is None else "")
        total += len(files)
        top[1] += hit[0]
        top[5] += hit[1]
        print(f"{label:<14} first {hit[0]}/{len(files)}  in five {hit[1]}/{len(files)}")
    print(f"all: first {top[1]}/{total}, in five {top[5]}/{total}")


if __name__ == "__main__":
    main()
