# Project rules

These rules are for everyone who changes this repository, people and coding tools alike.

## Design

**Always read [DESIGN.md](DESIGN.md) before you change anything a person can see or touch:** a screen, a sheet, a dialog, a message, an icon, a chart, a word on a button, an animation or a flow. It is the only source for how CaloLens looks and behaves.

- Use the tokens in `app/lib/core/theme.dart` and the shared parts in `app/lib/widgets/`. Do not write a colour, size, radius or distance into a screen.
- When a screen needs something DESIGN.md does not have, add it to DESIGN.md first, in the same change.
- Look at the result on a small phone (320px wide), with large text and with a screen reader label on every control.

## Code

See [CONTRIBUTING.md](CONTRIBUTING.md) for the checks and the code layout.
