# Porting an Obsidian theme to SilverBullet 3

Obsidian themes are mostly CSS variables plus element rules. SilverBullet 3 derives most of its interface from a few base variables, so a port is mainly a palette: map the source theme's tokens onto SB's base variables, check the result, and set a specific variable or write an element rule only where the derived look is wrong.

## Reading the source theme

- **Prefer the SCSS/source folder over the compiled `theme.css`.** Token files (`root.scss`, `variables.scss`, `colors.scss`) show the intent; the compiled file buries it under Style Settings and plugin overrides.
- **Collect:** the greyscale base (`--color-base-00…100`), the accent, the per-scheme overrides (`.theme-light` / `.theme-dark`), typography and the default workspace layout.
- **Licence:** check it, and credit the author on the library page.

## Variable map

| Obsidian | SilverBullet 3 |
| --- | --- |
| `--background-primary` | `--root-background-color` |
| `--background-primary-alt` | `--editor-code-background-color`, `--editor-blockquote-background-color`, `--editor-frontmatter-background-color`, `--editor-table-head-background-color` |
| `--background-secondary` | `--top-background-color`, `--panel-background-color`, `--bhs-background-color`, `--editor-panels-bottom-background-color` |
| `--background-modifier-border` | `--ui-surface-border-color` (most borders derive from it) |
| `--background-modifier-hover` | `--subtle-background-color` |
| `--background-modifier-cover` | `--modal-backdrop-color` |
| `--text-normal` / `--text-muted` / `--text-faint` | `--root-color` / `--subtle-color` / `--meta-color`, `--meta-subtle-color` |
| `--interactive-accent`, `--text-on-accent` | `--ui-accent-color`, `--ui-accent-contrast-color` |
| `--text-accent`, `--link-color` | `--link-color` |
| `--link-unresolved-color` | `--link-missing-color` |
| `--text-selection` | `--editor-selection-background-color` |
| `--text-highlight-bg` | `--highlight-color` |
| `--tag-color`, `--tag-background`, `--tag-border-color` | `--editor-hashtag-color`, `--editor-hashtag-background-color`, `--editor-hashtag-border-color` |
| `--code-normal`, `--code-comment`, `--code-string`, `--code-value`, `--code-function`, `--code-property`, `--code-operator` | `--editor-code-color`, `--editor-code-comment-color`, `--editor-code-string-color`, `--editor-code-number-color` / `--editor-code-atom-color`, `--editor-code-typename-color`, `--editor-code-variable-color`, `--editor-code-operator-color`. Keywords have no variable: SB only bolds them |
| `--color-red`, `-orange`, `-green`, `-blue` | `--tone-danger`, `--tone-warning`, `--tone-success`, `--tone-info` (admonitions, alerts and notifications use them) |
| `--file-line-width` | `--editor-width` |
| `--font-text`, `--font-interface`, `--font-monospace` | the theme's `fonts:` frontmatter (`editor`, `ui`, `code`), never CSS |
| `--font-text-size` | `fonts.editorSize` in the frontmatter |
| `--h1-size`…, `--h1-weight`… | element rules on `#sb-main .cm-editor .cm-line.sb-line-h1`… (the `.cm-line` matches core's specificity) |
| `--callout-*` | `.sb-admonition[admonition="x"]` with `--admonition-color`; core already draws tinted callouts with icons |

## Concept map

| Obsidian | SilverBullet 3 |
| --- | --- |
| Light and dark variants | two theme pages, each other's `counterpart` |
| Style Settings options | plain variables users override with an `html { … }` rule in their own `space-style` |
| Workspace card layout | `#sb-main` (chrome) and `#sb-editor` (card); see Baseline |
| Mobile | `@media (max-width: 600px)`; sidebars become drawers |
| Reading view, tabs, ribbon, status bar, canvas | no equivalent; skip them |

## Case study: Baseline

`Library/ilkersigirci/Themes/Baseline` in the `ilkersigirci/silverbullet-libraries` repo ports [Baseline](https://github.com/svnaxis/obsidian-baseline) (MIT) in about 100 lines.

- **Sources:** `src/app/root.scss` for tokens. `background-primary`=base-00, `primary-alt`=base-10, `secondary`=base-20, `border`=base-30; text normal/muted/faint are base-100/70/50; the accent is `#8a5cf5` (dark `#a68af9`).
- **Theme pages** hold only the palette: SB base variables plus two greys of its own (`--baseline-chrome`, `--baseline-block`).
- **Monochrome interface:** `--ui-accent-color` is the text color; purple is `--link-color` only, which hashtags and selection mix from.
- **Library page** maps the chrome and block greys onto specific variables, sets heading sizes and weights, and makes `#sb-editor` a card on the chrome, all inside `:where(html[data-sb-theme^="Library/ilkersigirci/Themes/Baseline/"])`.
- **Fonts:** Inter is built in; Fira Code comes from a font library the theme `requires`.
- **Not ported:** Baseline's 20+ colour schemes, the title inside the card (needs internal selectors), and Style Settings variants.
