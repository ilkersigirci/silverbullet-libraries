---
name: Library/ilkersigirci/Fonts/FiraCode
tags: meta/library
description: Fira Code, a monospace font with programming ligatures, to pick as your code font.
files:
- FiraCode/FiraCode-VF.woff2
- FiraCode/OFL.txt
---
**Fira Code** is a monospace font with ligatures for common programming symbols, such as `->`, `=>` and `!=`. Pick it as your *code* font: it sets code, frontmatter and Lua expressions, and the column grid list markers sit on.

Installing this library adds Fira Code to the fonts in Configuration → Appearance. Choose it as the Code font there, or in [[Library/Config]] with `config.set("fonts.code", "fira-code")`. The font file installs into your space, so it works offline and loads nothing from elsewhere.

# License
Fira Code is licensed under the SIL Open Font License 1.1; the license text ships alongside the font as `FiraCode/OFL.txt`. The file is the project's own variable webfont, unmodified, from the [6.2 release](https://github.com/tonsky/FiraCode/releases/tag/6.2) (`woff2/FiraCode-VF.woff2`, 113,088 bytes). One file covers every weight.

# Implementation
```space-lua
config.set("fonts.available.fira-code", {
  name = "Fira Code",
  family = "'Fira Code', ui-monospace, monospace",
  kind = "mono",
  faces = {
    { src = "Library/ilkersigirci/Fonts/FiraCode/FiraCode-VF.woff2", weight = 400 },
    { src = "Library/ilkersigirci/Fonts/FiraCode/FiraCode-VF.woff2", weight = 700 },
  },
  license = "OFL-1.1",
})
```
