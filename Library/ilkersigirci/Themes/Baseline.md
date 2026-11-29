---
name: Library/ilkersigirci/Themes/Baseline
tags: meta/library
description: Baseline and Baseline Dark, a port of the Obsidian Baseline theme.
files:
- Baseline/Light.md
- Baseline/Dark.md
requires:
- ../Fonts/FiraCode.md
---
A port of the [Baseline](https://github.com/svnaxis/obsidian-baseline) Obsidian theme (MIT, © Alexis C / svnaxis): Baseline's neutral greys, the page as a rounded card floating on grey chrome, Inter for text and Fira Code for code. The interface is monochrome; purple is kept for links and tags. [[Library/ilkersigirci/Themes/Baseline/Light|Baseline]] is the light theme and [[Library/ilkersigirci/Themes/Baseline/Dark|Baseline Dark]] the dark one.

Pick either in Configuration → Appearance → Theme, or with ${widgets.commandButton("Theme: Select")}. ${widgets.commandButton("Theme: Toggle Light/Dark")} switches between the two.

Both themes suggest Inter for your pages and [[Library/ilkersigirci/Fonts/FiraCode|Fira Code]] for code, at 16px. A font or size you pick in Configuration → Appearance wins over the suggestion.

# Customize
Your own `space-style` loads after the theme, so a plain `html` rule overrides it. For a wider page:

```css
html {
  --editor-width: 880px;
}
```

# Styles
These apply while a Baseline theme is active. They use SilverBullet's [theme variables](https://docs.silverbullet.md/Reference/Theming/Variables) and [stable selectors](https://docs.silverbullet.md/Reference/Theming/Selectors). The variables are set with zero specificity, so a plain `html { … }` rule of yours overrides them. To override one of the element rules, use a selector at least as specific and a lower priority, such as `/* priority: -1 */`, so yours loads later.

```space-style
:where(html[data-sb-theme^="Library/ilkersigirci/Themes/Baseline/"]) {
  --editor-width: 740px;

  /* The chrome around the page card */
  --top-background-color: var(--baseline-chrome);
  --panel-background-color: var(--baseline-chrome);
  --bhs-background-color: var(--baseline-chrome);
  --editor-panels-bottom-background-color: var(--baseline-chrome);
  --modal-background-color: var(--root-background-color);

  /* Code, quotes, frontmatter and table headers as quiet blocks. --baseline-block is
     translucent: the editor draws selections under the lines, so an opaque line
     background would hide them. */
  --editor-code-background-color: var(--baseline-block);
  --editor-blockquote-background-color: var(--baseline-block);
  --editor-blockquote-color: var(--root-color);
  --editor-frontmatter-background-color: var(--baseline-block);
  --editor-table-head-background-color: var(--baseline-block);

  /* Purple links and pill tags */
  --link-missing-color: color-mix(in srgb, var(--link-color) 70%, transparent);
  --editor-hashtag-color: var(--link-color);
  --editor-hashtag-background-color: color-mix(in oklch, var(--link-color) 10%, transparent);
  --editor-hashtag-border-color: color-mix(in oklch, var(--link-color) 15%, transparent);
  --editor-selection-background-color: color-mix(in srgb, var(--link-color) 22%, transparent);
  --highlight-color: rgb(255 208 0 / 0.4);

  /* Tone backgrounds from Baseline's colors */
  --tone-success-soft: color-mix(in srgb, var(--tone-success) 12%, var(--root-background-color));
  --tone-warning-soft: color-mix(in srgb, var(--tone-warning) 12%, var(--root-background-color));
  --tone-danger-soft: color-mix(in srgb, var(--tone-danger) 12%, var(--root-background-color));
  --tone-info-soft: color-mix(in srgb, var(--tone-info) 12%, var(--root-background-color));

  /* Medium-weight headings; h4 and h6 muted. `.cm-line` matches the specificity of
     core's bold heading rule, which this then overrides by loading later. */
  #sb-main .cm-editor .cm-line {
    &:is(.sb-line-h1, .sb-line-h2, .sb-line-h3, .sb-line-h4, .sb-line-h5, .sb-line-h6) {
      font-weight: 500;
      letter-spacing: normal;
    }
    &.sb-line-h1 { font-size: 1.5em; }
    &.sb-line-h2 { font-size: 1.25em; }
    &:is(.sb-line-h5, .sb-line-h6) { font-size: 0.9375em; }
    &:is(.sb-line-h4, .sb-line-h6) {
      font-weight: 600;
      color: var(--subtle-color);
    }
  }

  /* The page as a card on the chrome. The side panels (every other child of #sb-main,
     a structural rule) need no edge line beside it. */
  #sb-main {
    background-color: var(--baseline-chrome);
  }
  #sb-main > :not(#sb-editor) {
    border-color: transparent;
  }
  #sb-editor {
    height: auto;
    margin: 0 8px 8px;
    border: 1px solid var(--ui-surface-border-color);
    border-radius: var(--ui-radius-md);
    background-color: var(--root-background-color);
    overflow: hidden;
  }

  /* Phones: the page fills the screen */
  @media (max-width: 600px) {
    --top-background-color: var(--root-background-color);
    #sb-editor {
      margin: 0;
      border: 0;
      border-radius: 0;
    }
  }
}
```
