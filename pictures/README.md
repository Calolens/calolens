# Photos of dishes

The app downloads `v1/` from the main branch the first time it shows a dish, and looks for changes once a week. A change here reaches the phones without a new version of the app.

| File | What it is |
| - | - |
| `dishes/<id>.jpg` | One photo for each dish. The id is the one in `tools/food_db_builder/recipes` |
| `credits.json` | Who made each photo, its licence and its page. `same` means that two dishes share a photo |
| `v1/` | Both together, written by the tool below. Do not edit it |

## Add or change a photo

1. Take one with a free licence: CC0, public domain, CC BY or CC BY-SA. It shows only that dish, without people, hands or text. A photo you took yourself is welcome.
2. Save it as a JPEG of at most 600 pixels, without camera data.
3. Add it to `credits.json`. Set `cropped` when you cut it.
4. Run `python3 -m pip install Pillow`, then `python3 tools/dish_pictures/build.py`.

## Licences

The photos are not under the licence of the code. Each has its own, named in `credits.json`. They were made smaller, and those marked `cropped` were cut. The versions here are under the same licences as the originals.

They were chosen from the [Wikipedia image collection](https://huggingface.co/datasets/wikimedia/wit_base) that Wikimedia publishes for programs.
