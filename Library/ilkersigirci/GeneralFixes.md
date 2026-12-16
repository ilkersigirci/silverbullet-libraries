---
name: Library/ilkersigirci/GeneralFixes
tags: meta/library
description: Fixes for SilverBullet 3 bugs, such as the keyboard opening on Space tree taps and the vim status bar showing over pickers.
files:
- GeneralFixes/sidebar-keyboard.js
---
Fixes for bugs still present in SilverBullet 3.0.1. Each one changes only the case it fixes, so the library is safe on every device and with every theme. Remove a fix once SilverBullet fixes the bug itself.

# Tapping a Space tree folder opens the keyboard
On a phone or tablet, tapping a folder's arrow in the Space tree, or any row that doesn't open a page, hands focus to the panel's filter field, so the keyboard opens. SilverBullet does this to keep keyboard navigation working on desktop (`toggleExpanded` and `onTreeRowClick` in `client/navigator/ui/`). With this fix the field only takes focus when you tap it or use a keyboard, as SilverBullet already does for its pickers on touch screens.

* **Applies to:** touches in the Space tree, the Table of Contents and other side panels.
* **Leaves alone:** the page picker and command palette, mouse clicks and keyboards.

# The vim status bar shows over pickers
With vim mode on, the `--NORMAL--` bar at the bottom of the editor, and the `Ctrl-f` find bar, show on top of the page picker, the command palette and, on phones, the drawers. CodeMirror gives these bars a `z-index` above SilverBullet's own layers. The fix keeps CodeMirror's layers inside the editor with `isolation: isolate`.

# Heading marks are cut off on wide pages
When the cursor is on a heading, SilverBullet hangs its `#` marks to the left of the text whenever the editor is wider than 800px, a limit that matches the default `--editor-width`. With a wider page, such as `--editor-width: 880px`, the space left of the text can be narrower than the marks, so they and the cursor on them are cut off at the editor's edge. The fix lets the marks stick out only as far as there's room; when there isn't enough, the heading text moves right a little instead.

# Implementation
```space-lua
-- The browser imports a module once, so reloading scripts doesn't run a fix twice.
local ok, err = pcall(js.importFromSpace, "Library/ilkersigirci/GeneralFixes/sidebar-keyboard.js")
if not ok then
  print("General Fixes: could not load sidebar-keyboard.js: " .. tostring(err))
end
```

```space-style
/* The vim status bar shows over pickers: keep CodeMirror's layers inside the editor. */
#sb-editor {
  isolation: isolate;
}

/* Heading marks are cut off: hang them no further than the margin left of the text.
   That margin is half the editor's spare width (100cqi is #sb-editor's width, less
   16px for a scrollbar) plus the page's left padding: 20px, or 28px with a mouse,
   so 20px is the safe minimum. */
#sb-main .cm-editor .cm-line.sb-header-inside {
  text-indent: calc(-1 * (var(--sb-indent) + min(var(--sb-header-hang), max(0px, (100cqi - var(--editor-width) - 16px) / 2) + 20px)));
}

/* Inline flex drops the whitespace-only anonymous item after the marks.
   Keep the slot width and alignment while giving that space a caret box. */
#sb-main .cm-editor .sb-header-mark-slot {
  display: inline-block;
  text-align: right;
}
```
