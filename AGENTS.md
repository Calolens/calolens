# Project rules

These rules are for everyone who changes this repository, people and coding tools alike.

## Design

**Always read [DESIGN.md](DESIGN.md) before you change anything a person can see or touch:** a screen, a sheet, a dialog, a message, an icon, a chart, a word on a button, an animation or a flow. It is the only source for how CaloLens looks and behaves.

- Use the tokens in `app/lib/core/theme.dart` and the shared parts in `app/lib/widgets/`. Do not write a colour, size, radius or distance into a screen.
- When a screen needs something DESIGN.md does not have, add it to DESIGN.md first, in the same change.
- Look at the result on a small phone (320px wide), with large text and with a screen reader label on every control.

## Ease of use

**Build for an ordinary person who knows nothing about technology,** calories or AI, and who has one hand free.

- **Fewest touches.** Count the taps before and after a change. A common task never gets longer without a strong reason. Fill in what the app can work out, remember the last choice, and offer undo instead of asking "Are you sure?".
- **Plain words.** No technical terms, model names or error codes on everyday screens. They belong in the Engine and "How CaloLens works" pages. A problem says what to do next.
- **Smooth.** A control answers within 100ms, and slow work never blocks the page: it runs in the background and shows how far it is. Animations follow DESIGN.md and respect the phone's setting for less motion.

## Touch feedback

**Every new action gets touch feedback where it helps, and only there.** Choose the pattern by what the action means, from the table under "Touch" in [DESIGN.md](DESIGN.md#touch).

- Call `Feel` in `app/lib/core/feel.dart`. Never call `HapticFeedback` or a vibration from a screen.
- Keep the pitch true: up is higher than down, good news rises, what goes away falls.
- Scrolling, typing and plain navigation stay silent. Nothing repeats while the app waits.
- When no pattern fits, add it to DESIGN.md and to `Feel` first, in the same change.

## Documents

**Every change brings its documents and the website along, without being asked.** They are part of the same pull request, not a later one.

| When this changes | Update |
| - | - |
| What a user can do, or a limit of the app | `README.md`, and its pictures in `docs/images/` when a shown screen looks different |
| Something [the website](https://calolens.github.io) says or shows: a feature, a language, a provider or its models, a number, privacy, how to install the app, or a screen | `site/`: the texts in both `en.json` and `hi.json`, and the pictures in `site/images/en/` and `site/images/hi/` |
| How something works inside, or where data goes | `docs/system-design.md`, and `docs/threat-model.md` when privacy or security is touched |
| Goals, training or health advice | `docs/goals-and-training.md` |
| A model, a prompt or a measured result | `docs/model-checks.md`, with how it was measured |
| How something looks, feels or behaves | `DESIGN.md` |
| The version | `docs/releases/<version>.md`, see [docs/releasing.md](docs/releasing.md) |
| Set-up, folders or checks | `CONTRIBUTING.md` |

Write plainly, state only what was tested, and remove what is no longer true. A change that needs no document and no change on the website says so in its pull request.

**The website is the shop window, not a list of changes.** A new feature gets a place there when it helps a newcomer to decide, and then something less important makes room. Its rules are under "Website" in [DESIGN.md](DESIGN.md#website). Run `python3 site/build.py --check` before you commit. The version and the download button update themselves after a release.

## Code

See [CONTRIBUTING.md](CONTRIBUTING.md) for the checks and the code layout.

**CI runs only what a change needs, and never less.** The rules are in `.github/changes.sh`, and [docs/releasing.md](docs/releasing.md#what-runs-when) explains them. When a check starts to read a new file or folder, look at the rules in the same change. Leave a file out only when it cannot affect the check.
