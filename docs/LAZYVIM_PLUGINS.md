# LazyVim Plugins Reference

## Table of Contents

- [[#Coding]] - Code editing enhancements
  - [[#mini.pairs]] - Auto-insert matching brackets and quotes
  - [[#ts-comments.nvim]] - Smart comment handling with treesitter
  - [[#mini.ai]] - Extended text objects (functions, classes, args)
  - [[#lazydev.nvim]] - Neovim API documentation and completion

- [[#Colorscheme]] - Color themes
  - [[#tokyonight.nvim]] - Tokyo night color palette
  - [[#catppuccin]] - Catppuccin color palette

- [[#Editor]] - Core editor functionality
  - [[#grug-far.nvim]] - Search and replace with preview
  - [[#flash.nvim]] - Fast motion via labels
  - [[#which-key.nvim]] - Keybinding helper with menu
  - [[#gitsigns.nvim]] - Git diff markers in gutters
  - [[#trouble.nvim]] - Diagnostic list and quickfix
  - [[#todo-comments.nvim]] - Highlight TODO/FIXME comments

- [[#Formatting]] - Code formatting
  - [[#conform.nvim]] - Lightweight formatter integration

- [[#Linting]] - Code linting
  - [[#nvim-lint]] - Asynchronous linter framework

- [[#LSP]] - Language server protocol
  - [[#nvim-lspconfig]] - LSP server configuration
  - [[#mason.nvim]] - Package manager for LSP/linters/formatters
  - [[#mason-lspconfig.nvim]] - Bridge between mason and lspconfig

- [[#Treesitter]] - Syntax parsing and code understanding
  - [[#nvim-treesitter]] - Treesitter integration for parsing
  - [[#nvim-treesitter-textobjects]] - Code-aware text objects
  - [[#nvim-ts-autotag]] - Auto-close HTML/JSX tags

- [[#UI]] - User interface and visual enhancements
  - [[#bufferline.nvim]] - Tab-like buffer display
  - [[#lualine.nvim]] - Statusline generator
  - [[#noice.nvim]] - Notification and command UI redesign
  - [[#mini.icons]] - Icon configuration and support
  - [[#nui.nvim]] - UI component library
  - [[#snacks.nvim]] (UI features) - Dashboard, notifications, animations

- [[#Utilities]] - Utility functions and helpers
  - [[#snacks.nvim]] (Utility features) - Scratch, profiling, lazy loading
  - [[#persistence.nvim]] - Session management
  - [[#plenary.nvim]] - Lua utility library

---

## Overview

LazyVim organizes plugins into categories. Each plugin is a Lua table spec loaded by lazy.nvim.

---

## Core Plugins (lua/lazyvim/plugins/*.lua)

### Coding

#### mini.pairs
```lua
{
  "nvim-mini/mini.pairs",
  event = "VeryLazy",
}
```
**Purpose**: Auto-insert matching closing characters (`"`, `[`, `(`)
**Keybindings**: Automatic

#### ts-comments.nvim
```lua
{
  "folke/ts-comments.nvim",
  event = "VeryLazy",
}
```
**Purpose**: Enhanced comment syntax handling
**Keybindings**:
- `gc` - Toggle comment (motion)
- `gcc` - Toggle line comment

#### mini.ai
```lua
{
  "nvim-mini/mini.ai",
  event = "VeryLazy",
}
```
**Purpose**: Extended text objects for arguments, functions, classes
**Text Objects**:
- `aa`/`ia` - Argument
- `af`/`if` - Function
- `ac`/`ic` - Class
- `ao`/`io` - Code block

#### lazydev.nvim
```lua
{
  "folke/lazydev.nvim",
  ft = "lua",
}
```
**Purpose**: Lua LSP configuration for Neovim development
**Keybindings**: LSP keybindings apply

---

### Colorscheme

#### tokyonight.nvim
```lua
{
  "folke/tokyonight.nvim",
  lazy = true,
  priority = 1000,
}
```
**Purpose**: Default LazyVim colorscheme
**Variants**: storm, night, moon, day
**Command**: `:colorscheme tokyonight`

#### catppuccin
```lua
{
  "catppuccin/nvim",
  name = "catppuccin",
  lazy = true,
  priority = 1000,
}
```
**Purpose**: Alternative colorscheme
**Variants**: latte, frappe, macchiato, mocha
**Command**: `:colorscheme catppuccin`

---

### Editor

#### grug-far.nvim
```lua
{
  "MagicDuck/grug-far.nvim",
  cmd = "GrugFar",
}
```
**Purpose**: Search and replace in multiple files
**Keybindings**:
- `<leader>sr` - Search and replace

#### flash.nvim
```lua
{
  "folke/flash.nvim",
  event = "VeryLazy",
}
```
**Purpose**: Enhanced navigation with labels
**Keybindings**:
- `s` - Flash
- `S` - Flash treesitter
- `r` - Remote flash
- `R` - Treesitter search
- `<c-s>` - Toggle flash in search

#### which-key.nvim
```lua
{
  "folke/which-key.nvim",
  event = "VeryLazy",
}
```
**Purpose**: Keybinding popup helper
**Keybindings**: Shows on `<leader>` delay

#### gitsigns.nvim
```lua
{
  "lewis6991/gitsigns.nvim",
  event = { "LazyFile", "VeryLazy" },
}
```
**Purpose**: Git integration (signs, hunks, blame)
**Keybindings**:
- `]h` / `[h` - Next/prev hunk
- `<leader>ghs` - Stage hunk
- `<leader>ghr` - Reset hunk
- `<leader>ghS` - Stage buffer
- `<leader>ghu` - Undo stage hunk
- `<leader>ghR` - Reset buffer
- `<leader>ghp` - Preview hunk
- `<leader>ghb` - Blame line
- `<leader>ghB` - Blame buffer
- `<leader>ghd` - Diff this
- `<leader>ghD` - Diff this ~

#### trouble.nvim
```lua
{
  "folke/trouble.nvim",
  cmd = "Trouble",
}
```
**Purpose**: Diagnostics list with better UI
**Keybindings**:
- `<leader>xx` - Diagnostics (Trouble)
- `<leader>xX` - Buffer diagnostics
- `<leader>cs` - Symbols (Trouble)
- `<leader>cS` - LSP references
- `<leader>xL` - Location list
- `<leader>xQ` - Quickfix list

#### todo-comments.nvim
```lua
{
  "folke/todo-comments.nvim",
  cmd = { "TodoTrouble", "TodoTelescope" },
  event = "LazyFile",
}
```
**Purpose**: TODO/HACK/BUG comment highlighting
**Keybindings**:
- `]t` / `[t` - Next/prev todo
- `<leader>xt` - Todo (Trouble)
- `<leader>xT` - Todo/Fix/Fixme (Trouble)
- `<leader>st` - Todo
- `<leader>sT` - Todo/Fix/Fixme

---

### Formatting

#### conform.nvim
```lua
{
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
}
```
**Purpose**: Code formatter
**Keybindings**:
- `<leader>cf` - Format document/range
- `<leader>cF` - Format injected langs

**Formatters**: stylua, shfmt, fish_indent

---

### Linting

#### nvim-lint
```lua
{
  "mfussenegger/nvim-lint",
  event = "LazyFile",
}
```
**Purpose**: Asynchronous linter integration
**Keybindings**: Automatic on save

---

### LSP

#### nvim-lspconfig
```lua
{
  "neovim/nvim-lspconfig",
  event = "LazyFile",
}
```
**Purpose**: LSP client configuration
**Keybindings**:
- `gd` - Goto definition
- `gr` - References
- `gI` - Goto implementation
- `gy` - Goto type definition
- `gD` - Goto declaration
- `K` - Hover
- `gK` - Signature help
- `<c-k>` - Signature help (insert)
- `<leader>ca` - Code action
- `<leader>cc` - Run codelens
- `<leader>cC` - Refresh codelens
- `<leader>cr` - Rename
- `<leader>cR` - Rename file
- `<leader>cA` - Source action
- `]]` / `[[` - Next/prev diagnostic
- `]d` / `[d` - Next/prev diagnostic
- `]e` / `[e` - Next/prev error
- `]w` / `[w` - Next/prev warning

#### mason.nvim
```lua
{
  "mason-org/mason.nvim",
  cmd = "Mason",
}
```
**Purpose**: LSP/DAP/linter/formatter installer
**Command**: `:Mason`

#### mason-lspconfig.nvim
```lua
{
  "mason-org/mason-lspconfig.nvim",
}
```
**Purpose**: Bridge between mason and lspconfig
**Keybindings**: N/A (configuration)

---

### Treesitter

#### nvim-treesitter
```lua
{
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  event = { "LazyFile", "VeryLazy" },
}
```
**Purpose**: Syntax parsing and highlighting
**Commands**:
- `:TSUpdate` - Update parsers
- `:TSInstall {lang}` - Install parser
- `:TSUninstall {lang}` - Uninstall parser

**Keybindings** (incremental selection):
- `<c-space>` - Init selection
- `<c-space>` - Increment selection
- `<bs>` - Decrement selection

#### nvim-treesitter-textobjects
```lua
{
  "nvim-treesitter/nvim-treesitter-textobjects",
}
```
**Purpose**: Treesitter-based text objects
**Keybindings**:
- `]f` / `[f` - Next/prev function
- `]c` / `[c` - Next/prev class
- `]a` / `[a` - Next/prev parameter

#### nvim-ts-autotag
```lua
{
  "windwp/nvim-ts-autotag",
  event = "LazyFile",
}
```
**Purpose**: Auto-close HTML/JSX tags
**Keybindings**: Automatic

---

### UI

#### bufferline.nvim
```lua
{
  "akinsho/bufferline.nvim",
  event = "VeryLazy",
}
```
**Purpose**: Buffer tabs with icons
**Keybindings**:
- `<leader>bp` - Toggle pin
- `<leader>bP` - Delete non-pinned
- `<leader>bo` - Delete other buffers
- `<leader>br` - Delete buffers right
- `<leader>bl` - Delete buffers left
- `[b` / `]b` - Prev/next buffer
- `<S-h>` / `<S-l>` - Prev/next buffer

#### lualine.nvim
```lua
{
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
}
```
**Purpose**: Status line
**Sections**: mode, branch, diff, diagnostics, filename, progress

#### noice.nvim
```lua
{
  "folke/noice.nvim",
  event = "VeryLazy",
}
```
**Purpose**: UI replacement for messages, cmdline, popupmenu
**Keybindings**:
- `<leader>snl` - Noice last message
- `<leader>snh` - Noice history
- `<leader>sna` - Noice all
- `<leader>snd` - Dismiss noice
- `<c-f>` - Scroll forward (cmdline)
- `<c-b>` - Scroll backward (cmdline)

#### mini.icons
```lua
{
  "nvim-mini/mini.icons",
  lazy = true,
}
```
**Purpose**: Icon support
**Keybindings**: N/A (icon provider)

#### nui.nvim
```lua
{
  "MunifTanjim/nui.nvim",
  lazy = true,
}
```
**Purpose**: UI component library
**Keybindings**: N/A (library)

#### snacks.nvim (UI features)
```lua
{
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
}
```
**Purpose**: Dashboard, notifications, input, scroll, words
**Keybindings**:
- `<leader>n` - Notifications
- `<leader>un` - Dismiss notifications
- `<leader>bd` - Delete buffer
- `<leader>bo` - Delete other buffers
- `<leader>gg` - Lazygit
- `<leader>gG` - Lazygit (cwd)
- `<leader>gb` - Git browse
- `<leader>gB` - Git browse (open)
- `<leader>gf` - Lazygit file history
- `<leader>gl` - Lazygit log
- `<leader>cR` - Rename file
- `<leader>uz` - Zen mode
- `<leader>uZ` - Zoom
- `<leader>wm` - Maximize
- `<leader>.` - Scratch buffer
- `<leader>S` - Scratch buffer select
- `<leader>ug` - Toggle indent
- `<leader>uS` - Toggle scroll
- Dashboard shown on startup

---

### Utilities

#### snacks.nvim (Utility features)
```lua
{
  "folke/snacks.nvim",
}
```
**Purpose**: Bigfile, quickfile, terminal, scratch
**Keybindings**:
- `<leader>ft` - Terminal (cwd)
- `<leader>fT` - Terminal (root)
- `<c-/>` - Terminal (root)
- `<c-_>` - Terminal (root, alt)
- `<esc><esc>` - Normal mode (terminal)
- `<C-h/j/k/l>` - Navigate (terminal)

#### persistence.nvim
```lua
{
  "folke/persistence.nvim",
  event = "BufReadPre",
}
```
**Purpose**: Session management
**Keybindings**:
- `<leader>qs` - Restore session
- `<leader>qS` - Restore last session
- `<leader>qd` - Don't save session
- `<leader>ql` - Restore last session

#### plenary.nvim
```lua
{
  "nvim-lua/plenary.nvim",
  lazy = true,
}
```
**Purpose**: Library used by other plugins
**Keybindings**: N/A (library)

---

## Plugin Loading Events

- `LazyFile` - Custom event for file opening (optimized)
- `VeryLazy` - After startup
- `BufReadPre` - Before buffer read
- `BufWritePre` - Before buffer write
- `InsertEnter` - Entering insert mode
- `LspAttach` - LSP client attached

---

## Plugin Priorities

- `1000` - Colorschemes, snacks.nvim (load first)
- Default - Most plugins
- Lower values load later

---

## Lazy Loading Strategies

1. **Event-based**: `event = "VeryLazy"`
2. **Command-based**: `cmd = "CommandName"`
3. **Filetype-based**: `ft = "lua"`
4. **Key-based**: `keys = { "<leader>..." }`
5. **Dependencies**: Loaded when parent loads

---

## Common Plugin Patterns

### Basic Plugin
```lua
{
  "author/plugin",
  event = "VeryLazy",
  opts = {},
}
```

### Plugin with Custom Config
```lua
{
  "author/plugin",
  event = "VeryLazy",
  config = function()
    require("plugin").setup({...})
  end,
}
```

### Plugin with Keys
```lua
{
  "author/plugin",
  keys = {
    { "<leader>x", "<cmd>Command<cr>", desc = "Description" },
  },
}
```

### Plugin with Dependencies
```lua
{
  "author/plugin",
  dependencies = {
    "author/dependency",
  },
}
```

---

## LSP Server Installation

LazyVim uses mason.nvim to install LSP servers. Servers are configured in:
- Core: `lua/lazyvim/plugins/lsp/init.lua`
- Language extras: `lua/lazyvim/plugins/extras/lang/*.lua`

**Common servers**:
- `lua_ls` - Lua
- `vtsls` - TypeScript
- `pyright` - Python
- `rust_analyzer` - Rust
- `gopls` - Go
- `elixirls` - Elixir

---

## Formatter/Linter Installation

- **Formatters**: Configured via `conform.nvim`
- **Linters**: Configured via `nvim-lint`
- **Installation**: Via mason.nvim or system package manager

---

## Extra Plugins

LazyVim provides 112 optional extras in `lua/lazyvim/plugins/extras/`:

- **Enable**: `:LazyExtras` command
- **Configuration**: Saved to `lazyvim.json`
- **Categories**: ai, coding, dap, editor, formatting, lang, linting, lsp, test, ui, util, vscode

See `lazyvim-extras-reference.md` for complete list.
