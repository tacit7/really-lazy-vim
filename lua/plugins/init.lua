return {
  -- Shared utility library with helper function.
  { "nvim-lua/plenary.nvim" },

  -- Colorscheme: neondusk
  {
    "tacit7/neondusk",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd("colorscheme neondusk")
    end,
  },

  -- FZF-lua: fuzzy finder
  {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("fzf-lua").setup({})
    end,
  },
  --  Tree-sitter: real syntax parsing, not regex guessing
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
  },

  -- LSP configuration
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
  },

  -- Obsidian.nvim: Wiki-style links and markdown notes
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
  },
}
