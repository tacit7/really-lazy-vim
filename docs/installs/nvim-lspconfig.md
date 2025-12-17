# Nvim-LSPconfig Installation

## Overview
Language Server Protocol client for Neovim. Enables code completion, diagnostics, inline hints, and more via language servers.

## Installation Steps

1. Added to `lua/plugins/init.lua`:
```lua
{
  "neovim/nvim-lspconfig",
  config = function()
    local lspconfig = require("lspconfig")
    lspconfig.elixirls.setup({
      settings = {
        elixirLS = {
          enableTestLenses = true,
        },
      },
    })
    vim.lsp.inlay_hint.enable(true)
  end,
}
```

2. Synced with Lazy:
```
:Lazy sync
```

3. Configured ElixirLS language server:
   - Set `enableTestLenses: true` for code lenses on tests
   - Enabled inlay hints globally with `vim.lsp.inlay_hint.enable(true)`

## ElixirLS Setup

1. Required: ElixirLS installed on system
   - Check: `which elixir-ls`
   - Install via: `brew install elixir-ls` (macOS)

2. Reinitialized ElixirLS:
   ```bash
   rm -rf .elixir_ls
   ```
   This forces ElixirLS to rebuild on next open.

## Useful Commands

- `:LspInfo` - Show active LSP clients
- `:LspLog` - View LSP debug logs
- `:LspStart <server>` - Start a specific LSP
- `:LspStop <server>` - Stop a specific LSP

## Configured Servers

- **elixirls** - Elixir language server (v0.30.0)
  - Inlay hints enabled
  - Test lenses enabled
  - Attached to elixir, eelixir, heex, surface files
