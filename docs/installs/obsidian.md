# Obsidian.nvim Installation

## Overview
Wiki-style markdown link support for Neovim. Enables clicking/following `[[links]]` and `[[#anchors]]` in markdown files.

## Installation Steps

1. Added to `lua/plugins/init.lua`:
```lua
{
  "epwalsh/obsidian.nvim",
  version = "*",
  lazy = true,
  ft = "markdown",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  config = function()
    vim.opt.conceallevel = 1
    require("obsidian").setup({
      workspaces = {
        {
          name = "nvim-config",
          path = vim.fn.expand("~/.config/nvim"),
        },
      },
      completion = {
        nvim_cmp = false,
      },
      ui = {
        enable = true,
      },
    })
  end,
}
```

2. Synced with Lazy:
```
:Lazy sync
```

## Configuration Details

### conceallevel
- Set to `1` to enable Obsidian UI features
- Default Neovim value is `0` (show all characters)
- Obsidian requires `1` or `2` to render wiki-style links properly
- See: https://github.com/epwalsh/obsidian.nvim/issues/286

### Workspaces
- Defined one workspace pointing to `~/.config/nvim`
- Additional workspaces can be added for other note directories

### Completion
- Set `nvim_cmp = false` because nvim-cmp plugin not installed
- If you add nvim-cmp later, change to `true` for enhanced completion

### UI Features
- `ui.enable = true` - Renders wiki links nicely
- Requires `conceallevel = 1` or higher

## Usage

### Following Links

Place cursor on a link and use:
- `gf` - Vim's built-in "goto file" command (works with obsidian links)
- Works with formats:
  - `[[filename]]` - Link to file
  - `[[filename#section]]` - Link to file and section
  - `[[#section]]` - Link to section in current file

### Link Formats

```markdown
[[Notes]] - Links to Notes.md
[[Notes#heading]] - Links to heading in Notes.md
[[#TOC]] - Links to section in current file
[[../docs/guide#setup]] - Relative path with anchor
```

### Table of Contents

Use in markdown files:
```markdown
## Table of Contents

- [[#Section1]]
- [[#Section2]]

## Section1

Content here...

## Section2

More content...
```

## Dependencies

- `plenary.nvim` - Lua utility library (required)
- `nvim-cmp` - Optional, for completion

## Commands

- `:ObsidianInfo` - Show plugin status
- `:ObsidianNew <name>` - Create new note
- `:ObsidianOpen` - Open note in default app
- `:ObsidianSearch` - Search notes

## Troubleshooting

### "module 'cmp' not found"
- Means nvim-cmp not installed
- Fix: Set `nvim_cmp = false` in config (done)

### Links not rendering
- Check `conceallevel` is set to 1 or 2
- Run `:set conceallevel=1` to test

### `gf` not working on links
- Make sure cursor is directly on the link text
- Try `:ObsidianInfo` to verify plugin loaded

## Files Modified

- `lua/plugins/init.lua` - Added obsidian.nvim spec
