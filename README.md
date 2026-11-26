# GovStack theme for Marp

A [Marp](https://marp.app/) and [Marpit](https://marpit.marp.app/) theme with GovStack colours, typography, logo and illustrations.

The theme is a single file, `govstack.css`. The logo, bubbles, cubes and illustrations are embedded in it, so a deck needs no image files next to it and keeps working wherever it is moved.

![Title slide: electric blue background with the GovStack logo, a yellow "Demo" label, the heading "GovStack theme for Marp" and yellow, red and green bubbles](docs/screenshots/01-title.png)

## Preview

These slides come from [`demo.md`](demo.md).

| | |
|---|---|
| ![Type scale from heading 1 to heading 6](docs/screenshots/02-type-scale.png) | ![Body text with a list, inline code and a blockquote](docs/screenshots/03-body-text.png) |
| **Type scale**: IBM Plex Sans headings | **Body text**: Open Sans, lists, quotes and inline code |
| ![A two-column table](docs/screenshots/04-tables.png) | ![A YAML code block on a dark blue panel](docs/screenshots/05-code.png) |
| **Tables** | **Code** in IBM Plex Mono |
| ![Text beside the wallet illustration](docs/screenshots/06-illustration.png) | ![Dark blue slide with the chat illustration](docs/screenshots/07-dark-blue.png) |
| **Illustrations**: `illustration-wallet` | **Dark blue**: `invert illustration-chat` |
| ![Electric blue section slide with the cube stack](docs/screenshots/08-section.png) | |
| **Section break**: `blue` | |

## Use it in a deck

Set the theme in the deck's front matter:

```markdown
---
marp: true
theme: govstack
paginate: true
footer: My deck title
---
```

Then register the theme with the tool that renders the deck, as described below.

## Install

### VS Code, in every workspace (recommended)

Marp for VS Code can load a theme from a URL, which works in every workspace with nothing to install. Open your User settings (Command Palette → **Preferences: Open User Settings (JSON)**) and add:

```json
{
  "markdown.marp.themes": [
    "https://raw.githubusercontent.com/basicavisual/marp-theme-govstack/v0.1.1/govstack.css"
  ],
  "markdown.marp.html": "all"
}
```

Keep the version in the URL, so that a new release doesn't change existing decks until you update it. Don't use a jsDelivr URL with `@version` here: Marp for VS Code encodes the `@` as `%40`, and jsDelivr rejects that. After changing the URL, run **Developer: Reload Window**, because the extension caches the theme it fetched.

A local file path doesn't work in User settings. Marp for VS Code resolves every path from the current workspace folder and ignores anything outside it.

A workspace that sets its own `markdown.marp.themes` in `.vscode/settings.json` replaces this list instead of adding to it. In that workspace, include the theme URL in the workspace list too.

### VS Code, in one workspace

A path in `markdown.marp.themes` is resolved from the workspace root, and the file must be inside the workspace.

1. Put the theme inside your workspace, either by installing it with npm (see below) or by copying `govstack.css` into the workspace.
2. Add it to `.vscode/settings.json` at the workspace root:

   ```json
   {
     "markdown.marp.themes": ["./node_modules/marp-theme-govstack/govstack.css"],
     "markdown.marp.html": "all"
   }
   ```

   Adjust the path if you copied the file somewhere else. `markdown.marp.html` is needed for the `<mark>` pill label.

3. If VS Code asks whether to trust the workspace, say yes. Marp ignores workspace themes in untrusted workspaces.
4. If the preview doesn't update, run **Developer: Reload Window**.

### npm

From a local checkout:

```sh
npm install --save-dev ../marp-theme-govstack
```

From GitHub, pinned to a release:

```sh
npm install --save-dev github:basicavisual/marp-theme-govstack#v0.1.1
```

### Marp CLI

```sh
npx @marp-team/marp-cli --theme-set node_modules/marp-theme-govstack/govstack.css --html deck.md
```

Or put the settings in `.marprc.yml` next to your decks:

```yaml
html: true
themeSet:
  - ./node_modules/marp-theme-govstack/govstack.css
```

### Marp Core or Marpit in code

```js
import { readFileSync } from 'node:fs'
import { createRequire } from 'node:module'
import { Marp } from '@marp-team/marp-core'

const require = createRequire(import.meta.url)
const css = readFileSync(require.resolve('marp-theme-govstack'), 'utf8')

const marp = new Marp({ html: true })
marp.themeSet.add(css)
```

The same `themeSet.add(css)` call works on a `Marpit` instance.

### Troubleshooting

If the preview shows Marp's default theme, the theme failed to load. Marp doesn't say so in the preview. To find out why, open the newest extension log (`~/.config/Code/logs/<session>/window<n>/exthost/exthost.log` on Linux) and look for lines that mention `marp`. On other systems, find the logs folder with **Developer: Open Logs Folder**.

- `Failed fetching … (400)` or similar: the URL is wrong or unreachable. Open it in a browser to check.
- `Failed to register custom theme … Unknown word`: the CSS has a syntax error at the line given. See [Develop](#develop).
- No error: check that the deck's front matter says `theme: govstack`, that the workspace is trusted, and that a workspace setting isn't replacing the theme list.

## Slide classes

Set a class on one slide with `<!-- _class: name -->`, or on every following slide with `<!-- class: name -->`. Classes combine: `<!-- _class: invert illustration-chat -->`.

| Class | Effect |
|---|---|
| *(none)* | White slide, dark blue headings, small blue logo top right |
| `lead` | Title or closing slide: electric blue, content centred vertically, large white logo, brand bubbles |
| `blue` | Electric blue section slide with the cube stack |
| `invert` | Dark blue slide with yellow accents and white logo |
| `bubbles` | Adds the brand bubbles to any slide |
| `cubes` | Adds the cube stack to any slide |
| `illustration-<name>` | Places an illustration in a right-hand column and narrows the text |
| `dense` | Smaller code blocks for long listings |
| `plain` | Removes the logo and all decoration |

Illustrations: `catalogue`, `chat`, `documents`, `high-five`, `layers`, `map`, `shapes`, `wallet`.

The blue pill label from the GovStack style guide is written as `<mark>Label</mark>`. It needs HTML enabled.

## Colours and type

| Token | Value |
|---|---|
| `--gs-dark-blue` | `#0A0050` |
| `--gs-electric-blue` | `#0539E3` |
| `--gs-green` | `#2BC582` |
| `--gs-red` | `#FF4042` |
| `--gs-yellow` | `#FEC800` |
| `--gs-dark-grey` | `#808080` |
| `--gs-light-grey` | `#E9E9E9` |

Headings use IBM Plex Sans (heading 5 uses IBM Plex Mono), and body text uses Open Sans. The fonts load from Google Fonts. Offline, the slides fall back to system fonts.

## Develop

- `govstack.css` is the theme. Edit it directly, except for the block between `@assets:start` and `@assets:end`, which is generated.
- `assets/` holds the source images. After changing them, run `npm run embed` (or `python3 tools/embed-assets.py`) to regenerate the embedded block.
- `npm run check` (or `tools/check-theme.sh`) confirms the theme parses. Marp silently falls back to its default theme on any CSS syntax error, and this script prints the error and its line number instead.
- `demo.md` shows every slide style. `npm run demo` renders it to `demo.html`, and `npm run screenshots` (or `tools/screenshots.sh`) regenerates the images in `docs/screenshots/`. If you add or remove a demo slide, update the list of names in the script.
- To release, bump `version` in `package.json`, add a section to `CHANGELOG.md`, update the version in the URL and npm examples in this README, commit, then tag `v<version>` and push the tag. Existing decks keep the version in their URL until someone updates it.
- `resources/` holds the GovStack style-guide sheets for colour and typography that the theme's tokens come from. They are reference only and are not shipped in the package.

## Licence

The theme code (CSS, scripts and documentation) is released under the [MIT License](LICENSE).

### Brand assets are excluded

The MIT License does not cover the GovStack brand assets in this repository. These are:

- the GovStack name and logo (`assets/logo-govstack*.svg`)
- the illustrations, bubbles and cubes (`assets/illustration-*`, `assets/*-bubble.png`, `assets/cubes.svg`)
- the same images embedded as data URIs in the generated `@assets` block of `govstack.css`
- the style-guide sheets in `resources/`

They remain the property of GovStack. They are included so that the theme can be used for GovStack presentations. Using them for anything else, or in a way that suggests GovStack endorsement, requires permission from GovStack. To reuse the theme for another brand, replace the files in `assets/` and run `npm run embed`.
