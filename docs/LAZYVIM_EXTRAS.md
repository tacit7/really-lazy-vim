# LazyVim Extras Plugin Reference

## AI Assistants (9 plugins)

### avante.nvim
- **Repo**: `yetone/avante.nvim`
- **Purpose**: AI-powered code suggestions and chat interface
- **Keybindings**:
  - `<leader>aa` - Ask Avante
  - `<leader>ar` - Refresh
  - `<leader>ae` - Edit

### claude-code
- **Repo**: Custom Claude Code integration
- **Purpose**: Claude AI integration for Neovim
- **Keybindings**: TBD based on integration

### codeium.nvim
- **Repo**: `Exafunction/codeium.nvim`
- **Purpose**: Free AI code completion
- **Keybindings**: Integrates with completion engine (nvim-cmp/blink)

### copilot.lua
- **Repo**: `zbirenbaum/copilot.lua`
- **Purpose**: GitHub Copilot integration
- **Keybindings**:
  - Completion engine integration
  - `<leader>at` - Toggle Copilot

### copilot-chat.nvim
- **Repo**: `CopilotC-Nvim/CopilotChat.nvim`
- **Purpose**: Chat interface for GitHub Copilot
- **Keybindings**:
  - `<leader>aa` - Copilot Chat
  - `<leader>ax` - Clear Chat
  - `<leader>aq` - Quick Chat

### copilot-native
- **Repo**: Native Copilot LSP
- **Purpose**: Use official Copilot LSP server
- **Keybindings**: Same as copilot.lua

### sidekick.nvim
- **Repo**: `someone/sidekick.nvim`
- **Purpose**: AI coding assistant
- **Keybindings**: TBD

### supermaven.nvim
- **Repo**: `supermaven-inc/supermaven-nvim`
- **Purpose**: Fast AI code completion
- **Keybindings**: Completion engine integration

### tabnine.nvim
- **Repo**: `codota/tabnine-nvim`
- **Purpose**: TabNine AI completion
- **Keybindings**: Completion engine integration

---

## Coding Enhancements (8 plugins)

### blink.cmp
- **Repo**: `saghen/blink.cmp`
- **Purpose**: Fast completion engine (alternative to nvim-cmp)
- **Keybindings**:
  - `<C-space>` - Trigger completion
  - `<C-n>/<C-p>` - Navigate items
  - `<CR>` - Confirm

### luasnip
- **Repo**: `L3MON4D3/LuaSnip`
- **Purpose**: Snippet engine
- **Keybindings**:
  - `<Tab>` - Expand/jump forward
  - `<S-Tab>` - Jump backward

### mini-comment
- **Repo**: `echasnovski/mini.comment`
- **Purpose**: Commenting plugin
- **Keybindings**:
  - `gc` - Toggle comment (motion)
  - `gcc` - Toggle comment line

### mini-snippets
- **Repo**: `echasnovski/mini.snippets`
- **Purpose**: Snippet support via mini.nvim
- **Keybindings**: Integrated with completion

### mini-surround
- **Repo**: `echasnovski/mini.surround`
- **Purpose**: Add/delete/change surroundings (quotes, brackets, etc.)
- **Keybindings**:
  - `sa` - Add surrounding
  - `sd` - Delete surrounding
  - `sr` - Replace surrounding

### neogen
- **Repo**: `danymat/neogen`
- **Purpose**: Generate annotations/docstrings
- **Keybindings**:
  - `<leader>cn` - Generate annotation

### nvim-cmp
- **Repo**: `hrsh7th/nvim-cmp`
- **Purpose**: Completion engine (default)
- **Keybindings**:
  - `<C-space>` - Trigger completion
  - `<C-n>/<C-p>` - Navigate
  - `<C-b>/<C-f>` - Scroll docs

### yanky.nvim
- **Repo**: `gbprod/yanky.nvim`
- **Purpose**: Enhanced yank/paste with history
- **Keybindings**:
  - `<leader>p` - Paste from yank history
  - `p`/`P` - Enhanced paste
  - `gp`/`gP` - Put and leave cursor after

---

## Debug Adapter Protocol (2 plugins)

### nvim-dap (core)
- **Repo**: `mfussenegger/nvim-dap`
- **Purpose**: Debug Adapter Protocol client
- **Keybindings**:
  - `<leader>db` - Toggle breakpoint
  - `<leader>dc` - Continue
  - `<leader>di` - Step into
  - `<leader>do` - Step over
  - `<leader>dO` - Step out
  - `<leader>dr` - Toggle REPL
  - `<leader>dl` - Run last
  - `<leader>du` - Toggle UI
  - `<leader>dw` - Widgets

### nvim-dap-ui
- **Repo**: `rcarriga/nvim-dap-ui`
- **Purpose**: UI for nvim-dap
- **Keybindings**: Integrated with nvim-dap

### mason-nvim-dap
- **Repo**: `jay-babu/mason-nvim-dap.nvim`
- **Purpose**: Bridge mason and nvim-dap
- **Keybindings**: N/A (configuration)

### nlua
- **Repo**: `jbyuki/one-small-step-for-vimkind`
- **Purpose**: Debug Lua in Neovim
- **Keybindings**: Same as nvim-dap

---

## Editor Features (18 plugins)

### aerial.nvim
- **Repo**: `stevearc/aerial.nvim`
- **Purpose**: Code outline sidebar
- **Keybindings**:
  - `<leader>cs` - Symbols (aerial)

### dial.nvim
- **Repo**: `monaqa/dial.nvim`
- **Purpose**: Enhanced increment/decrement
- **Keybindings**:
  - `<C-a>` - Increment
  - `<C-x>` - Decrement

### fzf.lua
- **Repo**: `ibhagwan/fzf-lua`
- **Purpose**: Fuzzy finder (alternative to telescope)
- **Keybindings**: Same as telescope bindings when enabled

### harpoon2
- **Repo**: `ThePrimeagen/harpoon`
- **Purpose**: Quick file navigation/bookmarks
- **Keybindings**:
  - `<leader>h` - Harpoon file
  - `<leader>H` - Harpoon menu

### illuminate.nvim
- **Repo**: `RRethy/vim-illuminate`
- **Purpose**: Highlight word under cursor across buffer
- **Keybindings**:
  - `]]` - Next reference
  - `[[` - Previous reference

### inc-rename.nvim
- **Repo**: `smjonas/inc-rename.nvim`
- **Purpose**: Incremental LSP rename with preview
- **Keybindings**:
  - `<leader>cr` - Rename

### leap.nvim
- **Repo**: `ggandor/leap.nvim`
- **Purpose**: Motion plugin (alternative to flash)
- **Keybindings**:
  - `s` - Leap forward
  - `S` - Leap backward
  - `gs` - Leap from windows

### mini-diff
- **Repo**: `echasnovski/mini.diff`
- **Purpose**: Git diff visualization
- **Keybindings**:
  - `<leader>go` - Overlay diff

### mini-files
- **Repo**: `echasnovski/mini.files`
- **Purpose**: File explorer
- **Keybindings**:
  - `<leader>fm` - File explorer (mini.files)
  - `<leader>fM` - File explorer in cwd

### mini-move
- **Repo**: `echasnovski/mini.move`
- **Purpose**: Move lines and selections
- **Keybindings**:
  - `<M-h>` - Move left
  - `<M-j>` - Move down
  - `<M-k>` - Move up
  - `<M-l>` - Move right

### navic
- **Repo**: `SmiteshP/nvim-navic`
- **Purpose**: LSP breadcrumbs in statusline
- **Keybindings**: N/A (statusline integration)

### neo-tree.nvim
- **Repo**: `nvim-neo-tree/neo-tree.nvim`
- **Purpose**: File tree explorer
- **Keybindings**:
  - `<leader>fe` - File explorer (neo-tree)
  - `<leader>fE` - File explorer in cwd
  - `<leader>ge` - Git explorer
  - `<leader>be` - Buffer explorer

### outline.nvim
- **Repo**: `hedyhli/outline.nvim`
- **Purpose**: Symbol outline sidebar
- **Keybindings**:
  - `<leader>cs` - Symbols (outline)

### overseer.nvim
- **Repo**: `stevearc/overseer.nvim`
- **Purpose**: Task runner
- **Keybindings**:
  - `<leader>ow` - Overseer run
  - `<leader>oo` - Overseer toggle

### refactoring.nvim
- **Repo**: `ThePrimeagen/refactoring.nvim`
- **Purpose**: Refactoring operations
- **Keybindings**:
  - `<leader>rs` - Refactor (visual mode)
  - `<leader>ri` - Inline variable
  - `<leader>rb` - Extract block
  - `<leader>rf` - Extract function

### snacks_explorer.lua
- **Repo**: Part of `folke/snacks.nvim`
- **Purpose**: Snacks file explorer
- **Keybindings**:
  - `<leader>fe` - Explorer (when enabled)

### snacks_picker.lua
- **Repo**: Part of `folke/snacks.nvim`
- **Purpose**: Snacks fuzzy picker
- **Keybindings**: Replaces telescope bindings when enabled

### telescope.nvim
- **Repo**: `nvim-telescope/telescope.nvim`
- **Purpose**: Fuzzy finder (default)
- **Keybindings**:
  - `<leader><space>` - Find files
  - `<leader>/` - Grep
  - `<leader>ff` - Find files
  - `<leader>fr` - Recent files
  - `<leader>fb` - Buffers
  - `<leader>fg` - Git files
  - `<leader>sg` - Grep
  - `<leader>sw` - Word
  - Many more...

---

## Formatting (3 plugins)

### biome
- **Repo**: Via `conform.nvim`
- **Purpose**: Biome formatter for JavaScript/TypeScript
- **Keybindings**:
  - `<leader>cf` - Format (uses conform)

### black
- **Repo**: Via `conform.nvim`
- **Purpose**: Black Python formatter
- **Keybindings**:
  - `<leader>cf` - Format

### prettier
- **Repo**: Via `conform.nvim`
- **Purpose**: Prettier formatter
- **Keybindings**:
  - `<leader>cf` - Format

---

## Language Support (49 plugins)

### angular
- **Servers**: angular language server
- **Treesitter**: angular

### ansible
- **Servers**: ansible-language-server
- **Treesitter**: yaml

### astro
- **Servers**: astro-language-server
- **Treesitter**: astro

### clangd (C/C++)
- **Servers**: clangd
- **Treesitter**: c, cpp

### clojure
- **Servers**: clojure-lsp
- **Treesitter**: clojure

### cmake
- **Servers**: cmake
- **Treesitter**: cmake

### dart
- **Servers**: dartls
- **Treesitter**: dart

### docker
- **Servers**: dockerls, docker_compose_language_service
- **Treesitter**: dockerfile

### dotnet
- **Servers**: omnisharp
- **Treesitter**: c_sharp

### elixir
- **Servers**: elixirls, next-ls
- **Treesitter**: elixir, heex, eex
- **Extra**: Elixir test integration

### elm
- **Servers**: elmls
- **Treesitter**: elm

### erlang
- **Servers**: erlangls
- **Treesitter**: erlang

### git
- **Purpose**: Enhanced git integration
- **Plugins**: neogit, diffview

### gleam
- **Servers**: gleam
- **Treesitter**: gleam

### go
- **Servers**: gopls
- **Treesitter**: go, gomod, gowork, gosum
- **Extra**: Go test integration, debug

### haskell
- **Servers**: hls
- **Treesitter**: haskell

### helm
- **Servers**: helm_ls
- **Treesitter**: helm

### java
- **Servers**: jdtls
- **Treesitter**: java

### json
- **Servers**: jsonls
- **Treesitter**: json, jsonc
- **Extra**: Schema store integration

### julia
- **Servers**: julials
- **Treesitter**: julia

### kotlin
- **Servers**: kotlin_language_server
- **Treesitter**: kotlin

### markdown
- **Servers**: marksman
- **Treesitter**: markdown, markdown_inline
- **Extra**: Render markdown, preview

### nix
- **Servers**: nixd, nil_ls
- **Treesitter**: nix

### ocaml
- **Servers**: ocamllsp
- **Treesitter**: ocaml

### php
- **Servers**: intelephense
- **Treesitter**: php

### python
- **Servers**: pyright, basedpyright, ruff, ruff_lsp
- **Treesitter**: python
- **Extra**: Python test integration, debug

### ruby
- **Servers**: ruby_lsp, solargraph
- **Treesitter**: ruby

### rust
- **Servers**: rust-analyzer
- **Treesitter**: rust
- **Extra**: Rust tools, crates.nvim

### scala
- **Servers**: metals
- **Treesitter**: scala

### sql
- **Servers**: sqlls
- **Treesitter**: sql

### svelte
- **Servers**: svelte
- **Treesitter**: svelte

### tailwind
- **Servers**: tailwindcss
- **Purpose**: Tailwind CSS IntelliSense

### terraform
- **Servers**: terraformls, tflint
- **Treesitter**: terraform, hcl

### typescript
- **Servers**: vtsls, tsserver
- **Treesitter**: typescript, tsx
- **Extra**: TypeScript utils, organize imports

### vue
- **Servers**: volar
- **Treesitter**: vue

### yaml
- **Servers**: yamlls
- **Treesitter**: yaml
- **Extra**: Schema store integration

### zig
- **Servers**: zls
- **Treesitter**: zig

*(And 14 more language extras: ember, lean, nushell, prisma, r, rego, solidity, tex, thrift, toml, twig, typst)*

---

## Linting (1 plugin)

### eslint
- **Repo**: Via `nvim-lint`
- **Purpose**: ESLint integration
- **Keybindings**: Automatic on save

---

## LSP Extras (2 plugins)

### neoconf.nvim
- **Repo**: `folke/neoconf.nvim`
- **Purpose**: Project-local LSP configuration
- **Keybindings**: N/A (configuration)

### none-ls.nvim
- **Repo**: `nvimtools/none-ls.nvim`
- **Purpose**: LSP bridge for non-LSP tools (formerly null-ls)
- **Keybindings**: N/A (configuration)

---

## Testing (1 plugin)

### neotest (core)
- **Repo**: `nvim-neotest/neotest`
- **Purpose**: Test runner framework
- **Keybindings**:
  - `<leader>tt` - Run test
  - `<leader>tT` - Run all tests
  - `<leader>tr` - Run nearest test
  - `<leader>tl` - Run last test
  - `<leader>ts` - Toggle summary
  - `<leader>to` - Show output
  - `<leader>tO` - Toggle output panel
  - `<leader>tS` - Stop

---

## UI Enhancements (9 plugins)

### alpha.nvim
- **Repo**: `goolord/alpha-nvim`
- **Purpose**: Start screen
- **Keybindings**: Shown on startup

### dashboard-nvim
- **Repo**: `nvimdev/dashboard-nvim`
- **Purpose**: Dashboard (alternative to alpha)
- **Keybindings**: Shown on startup

### edgy.nvim
- **Repo**: `folke/edgy.nvim`
- **Purpose**: Window layout manager for sidebars
- **Keybindings**:
  - `<leader>ue` - Toggle edgy
  - `<leader>uE` - Select edgy window

### indent-blankline.nvim
- **Repo**: `lukas-reineke/indent-blankline.nvim`
- **Purpose**: Indentation guides
- **Keybindings**:
  - `<leader>ug` - Toggle indent guides

### mini-animate
- **Repo**: `echasnovski/mini.animate`
- **Purpose**: Smooth scrolling/cursor animations
- **Keybindings**:
  - `<leader>ua` - Toggle animations

### mini-indentscope
- **Repo**: `echasnovski/mini.indentscope`
- **Purpose**: Indent scope indicator
- **Keybindings**: N/A (visual indicator)

### mini-starter
- **Repo**: `echasnovski/mini.starter`
- **Purpose**: Start screen (alternative to alpha)
- **Keybindings**: Shown on startup

### smear-cursor
- **Repo**: `sphamba/smear-cursor.nvim`
- **Purpose**: Smooth cursor motion
- **Keybindings**: N/A (automatic)

### treesitter-context
- **Repo**: `nvim-treesitter/nvim-treesitter-context`
- **Purpose**: Show context at top of screen
- **Keybindings**:
  - `<leader>ut` - Toggle treesitter context

---

## Utilities (9 plugins)

### chezmoi.nvim
- **Repo**: `xvzc/chezmoi.nvim`
- **Purpose**: Chezmoi dotfile manager integration
- **Keybindings**: Automatic in chezmoi directories

### dot
- **Repo**: Dotfile support extras
- **Purpose**: Enhanced dotfile editing
- **Keybindings**: N/A

### gh.nvim
- **Repo**: `ldelossa/gh.nvim`
- **Purpose**: GitHub CLI integration
- **Keybindings**:
  - `<leader>ghc` - GitHub commands
  - `<leader>ght` - GitHub threads

### gitui
- **Repo**: Via terminal integration
- **Purpose**: GitUI TUI integration
- **Keybindings**:
  - `<leader>gu` - GitUI

### mini-hipatterns
- **Repo**: `echasnovski/mini.hipatterns`
- **Purpose**: Highlight patterns (colors, TODOs, etc.)
- **Keybindings**: N/A (automatic highlighting)

### octo.nvim
- **Repo**: `pwntester/octo.nvim`
- **Purpose**: GitHub issues/PRs in Neovim
- **Keybindings**:
  - `<leader>gi` - List issues
  - `<leader>gI` - Search issues
  - `<leader>gp` - List PRs
  - `<leader>gP` - Search PRs
  - `<leader>gr` - List repos
  - `<leader>gS` - Search

### project.nvim
- **Repo**: `ahmedkhalf/project.nvim`
- **Purpose**: Project management
- **Keybindings**:
  - `<leader>fp` - Projects

### rest.nvim
- **Repo**: `rest-nvim/rest.nvim`
- **Purpose**: REST client
- **Keybindings**:
  - `<leader>rr` - Run request

### startuptime.nvim
- **Repo**: `dstein64/vim-startuptime`
- **Purpose**: Startup time profiler
- **Keybindings**:
  - `:StartupTime`

---

## VSCode Integration (1 plugin)

### vscode.lua
- **Repo**: VSCode Neovim compatibility
- **Purpose**: Make LazyVim work in VSCode Neovim extension
- **Keybindings**: N/A (compatibility layer)

---

## Summary Statistics

- **Total extras**: 112 plugins
- **AI assistants**: 9
- **Coding enhancements**: 8
- **Debug support**: 2 (+ language-specific)
- **Editor features**: 18
- **Language support**: 49
- **UI enhancements**: 9
- **Utilities**: 9
- **Other**: 8

All keybindings use `<leader>` (space by default) as prefix.
