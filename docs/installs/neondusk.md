# Neondusk Colorscheme Installation

## Overview
Custom 3D neon colorscheme with spatial depth using color temperature and contrast asymmetry.

## Installation Steps

1. Added to `lua/plugins/init.lua`:
```lua
{
  "tacit7/neondusk",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd("colorscheme neondusk")
  end,
}
```

2. Cloned the repository to develop the theme:
```bash
git clone https://github.com/tacit7/neondusk.git /tmp/neondusk
```

3. Built the colorscheme with 3D depth principles:
   - Pure black background (#000000) for maximum void contrast
   - Muted body text (#f7cfe3) for asymmetric contrast
   - Bright accents (pink, purple, orange) that pop forward
   - Cool colors (blue) that recede
   - UI chrome darkened to recede into background

4. Pushed changes to GitHub repository:
   - Initial commit with dark variant
   - Updated markdown heading colors to bright red with black hash symbols
   - Changed strings to bright pink (#ff2a8f)
   - Updated comment color to purple (#3a234f)
   - Made netrw directories bright pink

5. Synced plugin in Neovim:
```
:Lazy sync neondusk
```

## Key Color Palette

- Background: #000000 (pure black)
- Foreground: #f7cfe3 (warm muted)
- Bright Pink: #ff2a8f (cyan replacement, strings)
- Bright Red: #ff1744 (markdown headers)
- Orange: #ff5c00 (characters)
- Yellow: #cfff04 (numbers)
- Green: #39ff14 (booleans, code)
- Purple: #3a234f (comments)

## Design Principles Applied

- Asymmetric contrast: muted text + bright accents
- Color temperature: warm advances, cool recedes
- No shadows: edge contrast creates depth
- No bold/italics: emphasis via color only
- Markdown hierarchy: hard emphasis on headers and bold text
