return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- Enable Elixir LSP
      vim.lsp.enable("elixirls")

      -- Basic LSP keymaps
      local opts = { noremap = true, silent = true }
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
      vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
      vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
      vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    end,
  },
}
