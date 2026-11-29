---
tags: meta/theme
displayName: Baseline Dark
description: Neutral dark greys with a floating page card, Inter and a purple accent for links and tags.
scheme: dark
counterpart: "[[Library/ilkersigirci/Themes/Baseline/Light]]"
fonts:
  editor: inter
  code: fira-code
  editorSize: 16
---
The dark half of [[Library/ilkersigirci/Themes/Baseline]].

```space-style
html {
  /* Baseline's greys: the page card, the chrome around it and quiet blocks */
  --root-background-color: #161616;
  --baseline-chrome: #1c1c1c;
  --baseline-block: rgb(255 255 255 / 0.009); /* about #181818 on the card */
  --ui-surface-border-color: #292929;
  --subtle-background-color: rgb(255 255 255 / 0.05);
  --root-color: #c1c1c1;
  --subtle-color: #898989;
  --meta-color: #555555;
  --meta-subtle-color: #555555;

  /* A monochrome interface: purple is only for links and tags */
  --ui-accent-color: #c1c1c1;
  --ui-accent-contrast-color: #161616;
  --link-color: #a68af9;
  --link-invalid-color: #d95a5f;

  --tone-success: #48c45a;
  --tone-warning: #db8650;
  --tone-danger: #d95a5f;
  --tone-info: #5694da;

  /* Code: GitHub's Primer palette */
  --editor-code-color: #c9d1d9;
  --editor-code-comment-color: #8b949e;
  --editor-code-variable-color: #ffa657;
  --editor-code-typename-color: #d2a8ff;
  --editor-code-string-color: #a5d6ff;
  --editor-code-number-color: #b5cea8;
  --editor-code-atom-color: #b5cea8;
  --editor-code-operator-color: #ff7b72;
}
```
