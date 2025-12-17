# Plenary.nvim Installation

## Overview
Lua utility library providing common functions and utilities used by other plugins.

## Installation Steps

1. Added to `lua/plugins/init.lua`:
```lua
{ "nvim-lua/plenary.nvim" },
```

2. Synced with Lazy:
```
:Lazy sync
```

## Purpose

Plenary provides:
- Job control and async operations
- Path and file utilities
- String and table utilities
- Test framework support
- Window and buffer utilities

## Dependencies

This plugin is a **dependency** for other plugins, not used directly by end user. It's required by fzf-lua and other tools.
