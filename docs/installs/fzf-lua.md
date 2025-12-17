# FZF-lua Installation

## Overview
Fast fuzzy finder using fzf as the search backend. Replaced Telescope for better performance.

## Installation Steps

1. Removed Telescope from `lua/plugins/init.lua`:
```lua
-- Removed this:
-- {
--   "nvim-telescope/telescope.nvim",
--   tag = "0.1.6",
--   dependencies = { "nvim-lua/plenary.nvim" },
--   config = function()
--     require("telescope").setup({})
--   end,
-- },
```

2. Added fzf-lua to `lua/plugins/init.lua`:
```lua
{
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("fzf-lua").setup({})
  end,
}
```

3. Synced with Lazy:
```
:Lazy sync
```

## Requirements

- `fzf` CLI tool installed on system

## Usage

Default key bindings (can be customized):
- `<leader>ff` - Find files
- `<leader>fg` - Grep search
- `<leader>fb` - Buffers
- `<leader>fh` - Help tags

Check fzf-lua docs for full command list.
