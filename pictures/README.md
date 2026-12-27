# Pictures of foods

Many foods share a picture: all beef steaks show the same one. The app downloads `v2/` from the main branch, through the jsDelivr CDN or from GitHub itself, and looks for changes once a week. A change here reaches the phones without a new version of the app.

| File | What it is |
| - | - |
| `catalog.json` | Every picture: what it shows, its file, who made it, its licence and its page |
| `links.json` | Which foods show it. `is` means exactly this food, `near` something similar. The app says so on the page of the food |
| `v2/large/` | The pictures. Each is named after its content, so a phone never keeps an old one |
| `v2/index.json`, `v2/small-*.bin` | All small versions in one file, written by the tool below. Do not edit them |
| `v1/` | For CaloLens 0.8.0, which knows only the dishes. Do not edit it |

## Add or change a picture

1. Take one with a free licence: CC0, public domain, CC BY or CC BY-SA. It shows only that food, without people, hands or text. A photo you took yourself is welcome.
2. Write a list with `path`, `name`, `author`, `licence` and `page` for each new key, as at the top of `tools/pictures/build.py`. Set `cropped` when you cut it.
3. Run `python3 -m pip install -r tools/pictures/requirements.txt`, then `python3 tools/pictures/build.py --add LIST`. It makes the picture small and removes the camera data.
4. Name its foods in `links.json`, and build the food database again. The id of each food is in `app/assets/food/core.sqlite`.

jsDelivr stops serving a repository that is too large. So keep pictures below about 30 KB.

## Licences

The pictures are not under the licence of the code. Each has its own, named in `catalog.json`. They were made smaller, and those marked `cropped` were cut. The versions here are under the same licences as the originals.

They were chosen from the [Wikipedia image collection](https://huggingface.co/datasets/wikimedia/wit_base) that Wikimedia publishes for programs.
