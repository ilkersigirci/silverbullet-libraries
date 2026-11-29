---
tags: meta/theme
displayName: Baseline
description: Neutral greys with a floating page card, Inter and a purple accent for links and tags.
scheme: light
counterpart: "[[Library/ilkersigirci/Themes/Baseline/Dark]]"
fonts:
  editor: inter
  code: fira-code
  editorSize: 16
---
The light half of [[Library/ilkersigirci/Themes/Baseline]].

```space-style
html {
  /* Baseline's greys: the page card, the chrome around it and quiet blocks */
  --root-background-color: #fdfdfd;
  --baseline-chrome: #f5f5f5;
  --baseline-block: rgb(0 0 0 / 0.02); /* #f8f8f8 on the card */
  --ui-surface-border-color: #ebebeb;
  --subtle-background-color: rgb(0 0 0 / 0.05);
  --root-color: #3d3d3d;
  --subtle-color: #747474;
  --meta-color: #b1b1b1;
  --meta-subtle-color: #b1b1b1;

  /* A monochrome interface: purple is only for links and tags */
  --ui-accent-color: #3d3d3d;
  --ui-accent-contrast-color: #fdfdfd;
  --link-color: #8a5cf5;
  --link-invalid-color: #fe7070;

  --tone-success: #4ad55f;
  --tone-warning: #f29a64;
  --tone-danger: #fe7070;
  --tone-info: #6aadfa;

  /* Code: GitHub's Primer palette */
  --editor-code-color: #1f2328;
  --editor-code-comment-color: #6e7781;
  --editor-code-variable-color: #953800;
  --editor-code-typename-color: #8250df;
  --editor-code-string-color: #0a3069;
  --editor-code-number-color: #098658;
  --editor-code-atom-color: #098658;
  --editor-code-operator-color: #cf222e;
}
```
