# Test space config

Opens both sidebars by default, so screenshots cover the tree and the table of contents. Set `theme` to the page of the theme under test; `Theme: Toggle Light/Dark` (run from the command palette) switches to its counterpart.

```space-lua
config.set("view.defaults", {
  ["std.spaceTree"] = { dock = "lhs", open = true, width = 280 },
  ["std.toc"] = { dock = "rhs", open = true, width = 240 },
})
-- config.set("theme", "Library/<author>/Themes/<Theme>/Light")
```
