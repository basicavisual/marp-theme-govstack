# Changelog

## 0.1.1 (2026-11-26)

- Inline code no longer wraps mid-word, so names like `high-five` stay on one line.
- Demo deck updated to show code, illustrations and combined classes.
- README shows screenshots of the demo, regenerated with `npm run screenshots`.

## 0.1.0 (2026-11-26)

First release.

- `govstack` theme for Marp and Marpit with the GovStack colour palette and type scale: IBM Plex Sans headings, IBM Plex Mono for heading 5 and code, Open Sans body text.
- Slide classes: `lead`, `blue`, `invert`, `bubbles`, `cubes`, `illustration-<name>`, `dense` and `plain`.
- Eight illustrations: `catalogue`, `chat`, `documents`, `high-five`, `layers`, `map`, `shapes` and `wallet`.
- GovStack logo on every slide, blue on white slides and white on blue and dark blue slides.
- Logo, bubbles, cubes and illustrations embedded in `govstack.css`, so decks need no image files and can be moved freely.
- `<mark>` pill label from the GovStack style guide.
- `tools/embed-assets.py` to regenerate the embedded images, and `tools/check-theme.sh` to catch CSS errors that make Marp fall back to its default theme.
