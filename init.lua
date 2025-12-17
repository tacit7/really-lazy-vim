-- ┌─────────────────────────────────────────────────────────┐
-- │ 󰈙 About this file                                       │
-- └─────────────────────────────────────────────────────────┘
--   This is a minimal Neovim config.
--   It sets basic sane editor default and bootstraps lazy.nvim. That is the 
--   the plugin manager not the distro. It then loads plugin specs from 
--   lua/plugins/.
--   Add plugins and keymaps gradually so you always know what changed and why.

--┌─────────────────────────────────────────────────────────┐
--│ 󰘳 Leader keys                                           │
--└─────────────────────────────────────────────────────────┘
--  The leader key is a prefix for your own shortcuts.
--  Space is common because it's easy to hit and mostly unused.
--  This must be set before plugins load or mappings break.

vim.g.mapleader = " "
vim.g.maplocalleader = " "


--┌─────────────────────────────────────────────────────────┐
--│  Basic editor behavior                                 │
--└─────────────────────────────────────────────────────────┘
--  Show absolute line numbers.

vim.opt.number = true

-- Show relative line numbers for faster movement.
-- Current line still shows the real number.

vim.opt.relativenumber = true

-- Convert tabs to spaces.
-- Prevents mixed indentation across editors.

vim.opt.expandtab = true

-- Number of spaces per indent level.

vim.opt.shiftwidth = 2

-- How wide the actual tab character is.

vim.opt.tabstop = 2

-- Basic automatic indentation.

vim.opt.smartindent = true

-- Enable true color in the terminal.
-- Required for most modern themes.

vim.opt.termguicolors = true

-- Always show the sign column.
-- This is where Neovim displays errors, warnings, git markers, and other
-- other things. Keeping it visible prevents text from shifting. 

vim.opt.signcolumn = "yes"

-- How quickly Vim reacts to events like save file or switch to file.
-- Lower feels faster; too low and it feels broken. 
-- It is in milliseconds.

vim.opt.updatetime = 250

-- Time to wait for mapped key sequences.
-- Keeps multi-key shortcuts usable.

vim.opt.timeoutlen = 400


--┌─────────────────────────────────────────────────────────┐
--│ 󰏗 Bootstrapping lazy.nvim                               │
--└─────────────────────────────────────────────────────────┘
--  lazy.nvim is the plugin manager.
--  This block checks if it exists.
--  If not, it clones it automatically.
--  This only runs on first startup.

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

-- Add lazy.nvim to the runtime path.
-- This makes require("lazy") available.
vim.opt.rtp:prepend(lazypath)


-- ┌─────────────────────────────────────────────────────────┐
-- │ 󰒲 Plugin setup                                          │
-- └─────────────────────────────────────────────────────────┘
-- Tell lazy.nvim where plugin specs live.
-- Every file in lua/plugins/ is a plugin definition.
-- No plugins are installed unless you add them.
require("lazy").setup("plugins")
