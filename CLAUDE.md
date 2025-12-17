# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a minimal Neovim configuration using lazy.nvim as the plugin manager. The setup is intentionally lean, prioritizing user control over a pre-configured distro. Plugins are loaded from `lua/plugins/` and can be added gradually.

## Directory Structure

- `init.lua` - Main entry point; sets leader keys, editor defaults, and bootstraps lazy.nvim
- `lua/plugins/init.lua` - Plugin specifications and configurations
- `lazy-lock.json` - Lock file for plugin versions

## Core Configuration

**Leader Key**: Space (set in init.lua:17-18)

**Editor Defaults** (init.lua):
- Line numbers: absolute + relative (faster navigation)
- Indentation: 2-space tabs, spaces (not tabs), smart auto-indent
- Terminal colors: truecolor enabled for proper theme rendering
- Sign column: always visible (prevents text shift when errors/warnings appear)
- Timing: updatetime 250ms, timeoutlen 400ms

## Plugins

**Lazy.nvim**: Plugin manager that auto-installs on first run (init.lua:81-96)

**Core Plugins**:
- `plenary.nvim` - Utility library dependency
- `nvim-treesitter` - Real syntax parsing (regex-based highlighting is unreliable)
  - Installed parsers: lua, vim, bash, markdown, json, yaml
  - Enables syntax highlighting and proper indentation
- `telescope.nvim` (v0.1.6) - Fuzzy finder for files, buffers, etc.

## Common Development Tasks

**Update Plugins**:
```
:Lazy update
```

**Update Treesitter Parsers**:
```
:TSUpdate
```

**Add a New Plugin**:
1. Edit `lua/plugins/init.lua`
2. Add plugin spec to the returned table (follow existing patterns)
3. Restart Neovim or run `:Lazy` to sync

**Check Plugin Issues**:
```
:Lazy
```
Opens lazy.nvim UI for debugging, viewing logs, and managing plugins.

## Editor Behavior Notes

- **Sign column always visible**: This is intentional. It prevents text from shifting when diagnostics appear.
- **Short updatetime (250ms)**: Balances responsiveness with system load. Lower values can cause flicker.
- **Relative line numbers**: Essential for Vim motions like `5j` (jump 5 lines down). Absolute number on current line aids context.
- **2-space indentation**: Configured globally; change `shiftwidth` and `tabstop` in init.lua if needed for different languages.
