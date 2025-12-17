# Nvim-Treesitter Installation

## Overview
Real syntax parsing using tree-sitter instead of regex. Provides accurate highlighting, indentation, and code understanding.

## Installation Steps

1. Added to `lua/plugins/init.lua`:
```lua
{
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  opts = {
    ensure_installed = {
      "lua",
      "vim",
      "elixir",
      "bash",
      "markdown",
      "json",
      "yaml",
    },
    highlight = {
      enable = true,
    },
    indent = {
      enable = true,
    },
  },
}
```

2. Synced with Lazy:
```
:Lazy sync
```

3. Treesitter automatically installed parsers and ran `:TSUpdate` on build.

## Installed Parsers

- lua - Neovim config files
- vim - Vim scripts
- elixir - Elixir source code
- bash - Shell scripts
- markdown - Markdown files
- json - JSON configuration
- yaml - YAML files

## Key Features Enabled

- **Highlighting**: Real syntax highlighting using AST
- **Indentation**: Automatic indentation based on syntax tree

## Useful Commands

- `:TSUpdate` - Update parsers
- `:TSInstall <language>` - Install new parser
- `:TSUninstall <language>` - Remove parser
- `:TSModuleInfo` - Check module status
