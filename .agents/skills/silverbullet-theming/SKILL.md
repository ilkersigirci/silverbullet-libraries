---
name: silverbullet-theming
description: Build, port or debug SilverBullet 3 themes, font libraries and style libraries. Covers theme pages (`meta/theme`), light/dark families, theme variables and stable selectors, fonts, how styles load, porting Obsidian themes, and a screenshot workflow against a throwaway SilverBullet container. Use when styling SilverBullet, writing or fixing a theme under Library/, porting a theme from another editor, or working out why a space-style rule does not apply.
---

# SilverBullet theming

SilverBullet (SB) 3 has native themes. A theme is a page under `Library/` tagged `meta/theme` with a `scheme`, whose `space-style` blocks apply only while it is the active theme. Most themes only set variables. Written against **SB 3.0.1**.

Read the official docs first; this skill only adds what they don't say:

- [Theming](https://docs.silverbullet.md/Reference/Theming): picking themes, how styles load, customizing on top of a theme.
- [Creating a Theme](https://docs.silverbullet.md/Reference/Theming/Creating%20a%20Theme): frontmatter, base vs specific variables, families, sharing.
- [Variables](https://docs.silverbullet.md/Reference/Theming/Variables) and [Selectors](https://docs.silverbullet.md/Reference/Theming/Selectors): the stable contract. Any other class, id or DOM structure is internal.
- [Fonts](https://docs.silverbullet.md/Reference/Theming/Fonts): font choice is the space's; a theme only suggests fonts in its frontmatter.

## Files in this skill

| Path | Use it for |
| --- | --- |
| `references/porting-obsidian.md` | Obsidian → SB variable and concept map, plus the Baseline case study |
| `assets/test-space/` | Seed for a scratch space: `Theme-Test.md` (exercises every element) and a `Library/Config.md` that opens both sidebars, with a line to pick the theme under test |
| `scripts/preview.sh` | Start or stop a throwaway SB server without accounts on any folder |
| `scripts/sbshot.mjs` | Screenshots and DOM probes with `playwright-core` |
| `scripts/fetch-core.sh` | Download SB's `main.css` to see what a rule has to override |

## Structure of a theme family

Copy the worked example, `Library/ilkersigirci/Themes/Baseline` in this repo:

- **Library page** `Library/<author>/Themes/<Name>.md`: `tags: meta/library`, `files:` listing the theme pages, `requires:` for font libraries. Its own `space-style` holds what both schemes share.
- **Theme pages** `<Name>/Light.md` and `<Name>/Dark.md`: `tags: meta/theme`, `scheme`, `displayName`, a quoted `counterpart: "[[…]]"`, and `fonts:` suggestions. Their `space-style` is the palette: SB base variables on plain `html`, plus any `--<name>-*` variables of the theme's own.
- **Shared styles** on the library page are always loaded, so scope them to the family with zero specificity, and nest the rest inside:

  ```css
  :where(html[data-sb-theme^="Library/<author>/Themes/<Name>/"]) {
    --editor-width: 740px;
    #sb-main .cm-editor .cm-line.sb-line-h1 { font-weight: 500; }
    @media (max-width: 600px) { --top-background-color: var(--root-background-color); }
  }
  ```

  `:where()` only zeroes the `html` part. Variables set directly in it beat core's `:where(html)` defaults by load order, and a user's plain `html { … }` beats them by specificity, wherever their page sorts. Nested element rules keep their own specificity: to beat a core rule, match its selector's specificity (e.g. core's headings are `#sb-main .cm-editor .cm-line.sb-line-h1`, so add `.cm-line`). Users then override them with an equally specific rule at a lower priority (`/* priority: -1 */`), because `Library/Config` sorts before `Library/<author>/…`.

## How styles load

From lowest to highest precedence: core CSS (`:where(html)` defaults), the chosen fonts, the active theme (on top of the built-in theme with the same scheme), then ordinary `space-style` blocks by priority (highest first, none counts as `0`), page name and position. Only pages under `Library/` run `space-style` and `space-lua`; elsewhere they show a lint warning.

## Gotchas

- **Base variables go on `html`.** Specific variables are derived there; a base variable set on another element doesn't re-derive them.
- **Don't set font variables in a theme** (`--ui-font`, `--editor-font`, `--editor-monospace-font`, `--editor-font-size`): SB warns, and they would override the user's choice. Use `fonts:` in the frontmatter. A font without a library gets one: `config.set("fonts.available.<key>", { name, family, kind, faces, license })` with the files under `files:` (see `Library/ilkersigirci/Fonts/FiraCode`).
- **Sidebar edge lines:** core draws a border between each sidebar and the editor with `--ui-surface-border-color` on internal classes, and no variable controls it. `#sb-main > :not(#sb-editor) { border-color: transparent; }` clears it with stable ids, but relies on the side panels being children of `#sb-main`, which is structure the docs call internal: re-check it on upgrades.
- **Margins on `#sb-editor`:** core sets `height: 100%`, so also set `height: auto`, or the bottom margin falls off-screen.
- **Dark modals** default to `--panel-background-color`. A theme that changes the panel color should set `--modal-background-color` too.
- **Backgrounds of editor lines must be translucent** (code, quotes, frontmatter, admonitions). CodeMirror draws the selection under the lines, so an opaque background hides it; core mixes these colors with `transparent`. For a fixed grey, use black or white at a low alpha that lands on it over the page color.
- **Keywords** in code have no variable; SB only bolds them.
- **Iframes** (Mermaid, HTML widgets, document editors) are separate documents that `space-style` doesn't reach.
- **CodeMirror virtualises lines:** only visible lines exist in the DOM, so probe after scrolling.
- **Phone breakpoint is 600px:** below it the sidebars become drawers with buttons in `#sb-top`.
- **Asset URLs must be relative:** `url(".fs/Library/<author>/…")`, so they also work when SB is served under a URL prefix.

## Verifying visually

Never ship blind. SB 3 always runs with spaces: `preview.sh` starts a server whose `users.json` is `{}` (no accounts) and whose one space allows anonymous access, with your folder mounted read-only.

```bash
S="$PWD/.agents/skills/silverbullet-theming"     # absolute path to this skill

# 1. Scratch space: the test pages, plus this repo's Library (theme, the fonts it requires)
SPACE=$(mktemp -d)
cp -r "$S/assets/test-space/." "$SPACE/" && cp -r Library "$SPACE/"
#    then uncomment and fill in the theme line in $SPACE/Library/Config.md

# 2. Start SB with the same image and URL prefix as production (prints the base URL)
"$S/scripts/preview.sh" start "$SPACE" --prefix /notes --image ghcr.io/silverbulletmd/silverbullet:3.0.1

# 3. playwright-core lives outside the repo; a Chromium is needed (see the script header)
mkdir -p /tmp/pw && cd /tmp/pw
[ -d node_modules/playwright-core ] || PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1 npm i playwright-core
node "$S/scripts/sbshot.mjs" --base http://127.0.0.1:3399/notes --page Theme-Test --scroll 0,900,1800 --out /tmp/shots/light

# 4. Clean up
"$S/scripts/preview.sh" stop
```

Edits to files in `$SPACE` reach the running server; take a new screenshot. Check these states:

| State | `sbshot.mjs` flags |
| --- | --- |
| The counterpart (dark) | `--press Control+/ --type "Theme: Toggle Light" --press Enter` |
| Phone | `--size 390x844` (touch and mobile emulation below 700px wide) |
| Phone drawer | `--size 390x844 --click "#sb-top .sb-mobile-dock-left"` |
| Page picker | `--press Control+k` |
| Command palette | `--press Control+/ --type nav` |
| Offline / sync error | `--offline 10000` |
| Long pages | `--scroll 0,900,1800,…` (one PNG per offset) |

Useful probes (`--eval`, add `--out -` to skip screenshots):

- Active theme and fonts: `[document.documentElement.dataset.sbTheme, getComputedStyle(document.documentElement).getPropertyValue("--editor-font")]`
- Font files: `[...document.fonts].map(f => f.family + " " + f.weight + " " + f.status)`
- Winning value: `getComputedStyle(document.querySelector("#sb-top")).backgroundColor`

In SB itself, **Workbench → Code** lists every loaded style block in order, grays out inactive themes' blocks, and shows whether the browser parsed them.

## Shipping

- Mirror the space layout in the repo: pages and their `files:` live at `Library/<author>/…`, the path they install to.
- List each library in the repository page `Library/Repository/<author>.md` (`tags: meta/repository`), one ` ```#meta/library/remote ` fence each, with `name`, `author`, `description`, `website`, `uri: github:<user>/<repo>@main/Library/<author>/….md` and, for libraries that require others, a copy of `requires`.
- Commit asset files (fonts, JS modules) yourself; ship redistributed fonts with their licence.
- **An update only re-downloads `files:` when the library page itself changed** (`updateLibrary` in `client/workbench/libraries/libraries_backend.ts`). When you change only a listed file, such as a theme page or a JS module, also change the library page, even if only its wording.
- Installed copies carry `share.uri`, `share.hash` and `share.mode: pull`. Updating them (Workbench → Libraries, or **Library: Update All**) replaces them, asking first when they were edited locally. Fix upstream, or override from the user's own `space-style`.

## Author's setup (ilkersigirci)

Skip this section on other machines.

- **Live space:** `~/Repos/Mine/silverbullet-notes`, bind-mounted into the container `silverbullet` (`~/docker/apps/silverbullet.yml`). It is served under the prefix `/notes`, behind tinyauth plus SB accounts, so agents can't log in: use `preview.sh … --prefix /notes`.
- **Installed copies** of this repo's libraries live at the same paths in that space (`Library/ilkersigirci/…`); keep them identical to the repo.
