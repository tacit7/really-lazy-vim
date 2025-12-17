# Neovim Configuration

A minimal, pragmatic Neovim setup built on lazy.nvim. Lean, fast, and extensible.

## Design Philosophy

- **Minimal by default**: Only essentials installed
- **User control**: Add plugins gradually, understand each change
- **Performance first**: No bloat, fast startup
- ** 3D visual hierarchy**: Custom colorscheme with spatial depth

## Default Plugins

### UI & Navigation
- **neondusk** - Custom 3D neon colorscheme with spatial depth via color temperature
- **fzf-lua** - Fast fuzzy finder with FZF integration
- **obsidian.nvim** - Wiki-style markdown links and navigation

### Syntax & Parsing
- **nvim-treesitter** - Real syntax parsing (not regex)
  - Installed parsers: lua, vim, elixir, bash, markdown, json, yaml

### Development
- **nvim-lspconfig** - LSP client configuration
  - ElixirLS pre-configured for Elixir projects

### Utilities
- **plenary.nvim** - Lua utility library (dependency)
- **nvim-web-devicons** - File icons for fzf-lua

## Quick Start

```bash
cd ~/.config/nvim
nvim
:Lazy sync
```

First run triggers lazy.nvim bootstrap and plugin installation.

## File Structure

```
~/.config/nvim/
├── init.lua              # Entry point, leader keys, editor defaults
├── lua/
│   └── plugins/
│       └── init.lua      # Plugin specifications
├── docs/                 # Documentation
│   ├── LAZY_CORE_PLUGINS.md        # Core plugins TOC
│   ├── LAZYVIM_EXTRAS.md           # LazyVim extras reference
│   ├── LAZYVIM_PLUGINS.md          # LazyVim plugins reference
│   └── installs/                   # Plugin installation guides
│       ├── neondusk.md
│       ├── fzf-lua.md
│       ├── nvim-treesitter.md
│       ├── nvim-lspconfig.md
│       ├── obsidian.md
│       ├── plenary.md
│       └── nvim-web-devicons.md
├── CLAUDE.md             # Claude Code instructions
└── README.md             # This file
```

## Key Commands

- `:Lazy` - Plugin manager UI
- `:TSUpdate` - Update Treesitter parsers
- `:LspInfo` - Check LSP status

## Adding Plugins

Edit `lua/plugins/init.lua` and add a new spec to the returned table. Example:

```lua
{
  "user/plugin",
  lazy = false,
  config = function()
    require("plugin").setup({})
  end,
}
```

Then run `:Lazy sync`.

## Editor Defaults

- Line numbers: absolute + relative
- Indentation: 2-space, spaces (not tabs)
- Sign column: always visible
- Terminal colors: truecolor enabled
- Treesitter highlighting: enabled
- Treesitter indentation: enabled
