# Nvim-web-devicons Installation

## Overview
File icons for various file types. Used by fzf-lua and other UI plugins for visual distinction.

## Installation Steps

1. Added as dependency in `lua/plugins/init.lua` (via fzf-lua):
```lua
{
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("fzf-lua").setup({})
  end,
}
```

2. Synced with Lazy:
```
:Lazy sync
```

## Purpose

Provides icons for:
- File types (.lua, .ex, .json, etc.)
- Directory icons
- File status indicators
- Terminal display in fzf-lua

## Dependencies

This plugin is a **dependency** for fzf-lua. Automatically installed when fzf-lua is synced.
