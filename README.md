# 🎮 Halo.nvim

A Neovim colorscheme inspired by the iconic Halo video game franchise. Experience the visual themes of four legendary factions across both light and dark variants.

## ✨ Features

- **10 Unique Variants** - 6 factions (UNSC, Covenant, Forerunner, Banished, Flood) with dark themes
- **Comprehensive Highlight Coverage** - 300+ highlight groups including editor UI, syntax, Treesitter, and LSP
- **Extensive Plugin Support** - Built-in integrations for 40+ popular Neovim plugins
- **Highly Configurable** - Customizable styles, colors, and transparency options
- **Performance Optimized** - Efficient color palette system with optional compilation
- **Semantic Colors** - Faction-themed colors inspired by Halo lore and UI elements

## 🎨 Variants

### UNSC (United Nations Space Command)

Military greens, MJOLNIR HUD blues, and tactical displays. The classic Spartan experience.

- `unsc-dark` - Deep military dark with olive drab accents
- `unsc-light` - Light tactical interface with sage green tones

### Covenant

Alien purples, plasma glows, and energy shields. The luminous aesthetic of the Covenant forces.

- `covenant-dark` - Deep purple with plasma pink and energy blue
- `covenant-light` - Soft lavender with ethereal glows

### Forerunner

Ancient oranges, sentinel golds, and hard-light blues. The technological majesty of the Forerunners.

- `forerunner-dark` - Obsidian black with sentinel orange accents
- `forerunner-light` - Bright constructor whites with golden highlights

### Banished

War reds, brutish grays, and molten oranges. The aggressive style of Atriox's forces.

- `banished-dark` - Deep war red with molten orange
- `banished-light` - Combat gray with blood red highlights

### Flood

Parasitic greens, diseased yellows, and organic corruption. The unsettling horror of the Flood.

- `flood-dark` - Sickly infection greens with spore yellow accents

## 📦 Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "wjpin84/halo.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("halo").setup({
      variant = "auto", -- auto, unsc-dark, covenant-dark, etc.
    })
    vim.cmd.colorscheme("halo")
  end,
}
```

### [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  "wjpin84/halo.nvim",
  config = function()
    require("halo").setup({
      variant = "auto",
    })
    vim.cmd.colorscheme("halo")
  end
}
```

### [vim-plug](https://github.com/junegunn/vim-plug)

```vim
Plug 'wjpin84/halo.nvim'

" In your init.vim after plug#end()
lua << EOF
require("halo").setup({
  variant = "auto",
})
EOF
colorscheme halo
```

### Manual

```bash
git clone https://github.com/wjpin84/halo.nvim ~/.config/nvim/pack/plugins/start/halo.nvim
```

## 🚀 Usage

### Basic Setup

```lua
-- Minimal setup with defaults
require("halo").setup()
vim.cmd.colorscheme("halo")
```

### Choose a Specific Variant

```lua
-- Using setup with variant
require("halo").setup({
  variant = "covenant-dark",
})
vim.cmd.colorscheme("halo")

-- Or use variant-specific colorscheme directly
vim.cmd.colorscheme("halo-forerunner-dark")
```

### Auto Mode (Default)

By default, `variant = "auto"` will select the appropriate theme based on `vim.o.background`:

- When `background = "dark"` → uses `unsc-dark`
- When `background = "light"` → uses `unsc-light`

You can customize the auto mode behavior:

```lua
require("halo").setup({
  variant = "auto",
  background = {
    light = "forerunner-light",
    dark = "covenant-dark",
  },
})
```

## ⚙️ Configuration

### Full Configuration Example

```lua
require("halo").setup({
  -- Variant selection
  variant = "auto", -- auto | unsc-dark | unsc-light | covenant-dark | covenant-light | forerunner-dark | forerunner-light | banished-dark | banished-light | flood-dark | swords-of-sanghelios-dark

  -- Auto mode variants
  background = {
    light = "unsc-light",
    dark = "unsc-dark",
  },

  -- Transparency
  transparent_background = false,

  -- Terminal colors
  term_colors = true,

  -- Dim inactive windows
  dim_inactive = {
    enabled = false,
    shade = "dark",
    percentage = 0.15,
  },

  -- Force disable styles
  no_italic = false,
  no_bold = false,
  no_underline = false,

  -- Customize styles for specific syntax groups
  styles = {
    comments = { "italic" },
    conditionals = { "italic" },
    loops = {},
    functions = {},
    keywords = {},
    strings = {},
    variables = {},
    numbers = {},
    booleans = {},
    properties = {},
    types = {},
    operators = {},
  },

  -- Override colors for specific variants
  color_overrides = {
    ["unsc-dark"] = {
      green = "#7ba428", -- Brighter olive
    },
  },

  -- Override specific highlight groups
  custom_highlights = function(colors)
    return {
      Comment = { fg = colors.overlay2, style = { "italic" } },
      ["@keyword.return"] = { fg = colors.mauve, style = { "bold" } },
    }
  end,

  -- Plugin integrations
  default_integrations = true,
  integrations = {
    treesitter = true,
    native_lsp = {
      enabled = true,
      virtual_text = {
        errors = { "italic" },
        hints = { "italic" },
        warnings = { "italic" },
        information = { "italic" },
      },
      underlines = {
        errors = { "underline" },
        hints = { "underline" },
        warnings = { "underline" },
        information = { "underline" },
      },
      inlay_hints = {
        background = true,
      },
    },
    cmp = true,
    gitsigns = true,
    telescope = true,
    nvimtree = true,
    neotree = true,
    dashboard = true,
    alpha = true,
    indent_blankline = {
      enabled = true,
      colored_indent_levels = false,
    },
    mini = true,
  },

  -- Compilation (for better performance)
  compile = {
    enabled = false,
    path = vim.fn.stdpath("cache") .. "/halo",
    suffix = "_compiled",
  },
})
```

### Transparent Background

```lua
require("halo").setup({
  transparent_background = true,
})
```

### Custom Highlight Groups

```lua
require("halo").setup({
  custom_highlights = function(colors)
    return {
      -- Make line numbers more subtle
      LineNr = { fg = colors.overlay0 },

      -- Brighter cursor line
      CursorLine = { bg = colors.surface1 },

      -- Custom color for specific Treesitter captures
      ["@variable.builtin"] = { fg = colors.red, style = { "italic" } },
    }
  end,
})
```

## 🔌 Supported Plugins

Halo.nvim includes built-in support for many popular plugins:

- **Completion**: nvim-cmp, coq_nvim
- **LSP**: native LSP, lspsaga, trouble.nvim, null-ls, symbols-outline
- **Git**: gitsigns.nvim, neogit, diffview.nvim, git-conflict.nvim
- **Treesitter**: nvim-treesitter, nvim-treesitter-context
- **Fuzzy Finders**: telescope.nvim, fzf-lua
- **File Explorers**: nvim-tree.lua, neo-tree.nvim, oil.nvim
- **UI**: lualine, bufferline, alpha-nvim, dashboard-nvim, which-key, noice.nvim
- **Utilities**: indent-blankline, mini.nvim, nvim-notify, nvim-navic
- **And many more!**

## 🎨 Color Palette Structure

Each variant provides a comprehensive color palette:

```lua
-- Access colors programmatically
local colors = require("halo.palettes").get_palette("unsc-dark")

-- Base colors
colors.base     -- Background
colors.mantle   -- Darker background
colors.crust    -- Darkest background

-- Surface layers
colors.surface0, colors.surface1, colors.surface2

-- Overlays
colors.overlay0, colors.overlay1, colors.overlay2

-- Text
colors.text, colors.subtext1, colors.subtext0

-- Accent colors (faction-specific)
colors.red, colors.orange, colors.yellow
colors.green, colors.teal, colors.blue
colors.lavender, colors.mauve, colors.pink

-- Semantic colors
colors.error, colors.warning, colors.info, colors.hint, colors.ok
```

## 🛠️ Utilities

### Darken/Lighten Colors

```lua
local utils = require("halo.utils")

-- Darken by 20%
local darker = utils.darken("#6b8e23", 0.2)

-- Lighten by 30%
local lighter = utils.lighten("#6b8e23", 0.3)

-- Blend two colors
local blended = utils.blend("#6b8e23", "#5b7f8f", 0.5)
```

### Get Current Colors

```lua
local colors = require("halo").get_colors()
print(vim.inspect(colors))
```

### Export OpenCode Themes

Halo.nvim includes JSON theme files for [OpenCode](https://opencode.ai/) integration. These themes are pre-generated and available in the `extras/opencode/` directory.

**Available theme files:**

- `halo_unsc_dark.json` / `halo_unsc_light.json`
- `halo_covenant_dark.json` / `halo_covenant_light.json`
- `halo_forerunner_dark.json` / `halo_forerunner_light.json`
- `halo_banished_dark.json` / `halo_banished_light.json`
- `halo_flood_dark.json` / `halo_flood_light.json`

**To use with OpenCode:**

1. Copy your desired theme file from `extras/opencode/` to your OpenCode themes directory
2. Select the theme in OpenCode settings

**To regenerate themes** (e.g., after modifying palettes):

```bash
cd ~/.config/nvim/pack/plugins/start/halo.nvim
lua scripts/generate_opencode_themes.lua
```

## 🧪 Testing

Run the test suite:

```bash
cd ~/.config/nvim/pack/plugins/start/halo.nvim
nvim --headless -c "luafile tests/test_basic.lua" -c "qa"
```

## 🤝 Contributing

Contributions are welcome! Whether it's bug reports, feature requests, or pull requests:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Adding New Plugin Integrations

1. Create a new file in `lua/halo/groups/integrations/`
2. Follow the existing pattern:

```lua
local M = {}

function M.get(colors, config)
  return {
    PluginHighlightGroup = { fg = colors.blue, bg = colors.base },
    -- More groups...
  }
end

return M
```

3. Add your integration to the `integrations` table in `config.lua`

## 📝 License

MIT License - see [LICENSE](LICENSE) for details

## 🎮 Acknowledgments

- Inspired by the legendary Halo franchise by Bungie and 343 Industries
- Color palette design influenced by in-game HUD elements and faction aesthetics
- Built with love for both Halo fans and Neovim enthusiasts

## 💬 Support

- **Issues**: [GitHub Issues](https://github.com/wjpin84/halo.nvim/issues)
- **Discussions**: [GitHub Discussions](https://github.com/wjpin84/halo.nvim/discussions)

---

**"Finish the fight... in style."** - Master Chief (probably)

## 🎯 Reactive.nvim Integration

Halo.nvim provides full support for [reactive.nvim](https://github.com/rasulomaroff/reactive.nvim), allowing dynamic cursor and cursorline colors that change based on your current Vim mode and operations.

### Available Presets

For each Halo variant, there are two types of presets available:

1. **Cursor presets** - Change cursor color based on mode
2. **Cursorline presets** - Change cursorline background based on mode

All 12 variants are supported:

- `halo-unsc-dark-cursor` / `halo-unsc-dark-cursorline`
- `halo-unsc-light-cursor` / `halo-unsc-light-cursorline`
- `halo-covenant-dark-cursor` / `halo-covenant-dark-cursorline`
- `halo-covenant-light-cursor` / `halo-covenant-light-cursorline`
- `halo-forerunner-dark-cursor` / `halo-forerunner-dark-cursorline`
- `halo-forerunner-light-cursor` / `halo-forerunner-light-cursorline`
- `halo-banished-dark-cursor` / `halo-banished-dark-cursorline`
- `halo-banished-light-cursor` / `halo-banished-light-cursorline`
- `halo-flood-dark-cursor` / `halo-flood-dark-cursorline`
- `halo-flood-light-cursor` / `halo-flood-light-cursorline`
- `halo-swords-of-sanghelios-dark-cursor` / `halo-swords-of-sanghelios-dark-cursorline`
- `halo-swords-of-sanghelios-light-cursor` / `halo-swords-of-sanghelios-light-cursorline`

### Setup Example

```lua
-- Using lazy.nvim
{
  "rasulomaroff/reactive.nvim",
  dependencies = { "wjpin84/halo.nvim" },
  config = function()
    require("reactive").setup({
      load = {
        "halo-unsc-dark-cursor",
        "halo-unsc-dark-cursorline",
      }
    })
  end,
}
```

### Mode-Specific Colors

The reactive presets provide distinct colors for different modes:

- **Normal mode** - Yellow (tactical awareness)
- **Insert mode** - Teal/Cyan (active input)
- **Visual mode** - Mauve/Purple (selection)
- **Replace mode** - Sapphire (active replacement)
- **Select mode** - Pink (special selection)
- **Operator-pending mode**:
  - Delete (`d`) - Red (destructive operation)
  - Yank (`y`) - Orange/Peach (copy action)
  - Change (`c`) - Blue (modification)
  - Case change (`gu`, `gU`, `g~`, `~`) - Gray

### Custom Integration

You can also create custom reactive presets using Halo's utility functions:

```lua
local palette = require("halo.palettes").get_palette("unsc_dark")
local reactive_utils = require("halo.lib.reactive")

-- Create a custom cursor preset
local my_cursor_preset = reactive_utils.cursor("my-custom-cursor", palette)

-- Create a custom cursorline preset
local my_cursorline_preset = reactive_utils.cursorline("my-custom-cursorline", palette)

require("reactive").add_preset(my_cursor_preset)
require("reactive").add_preset(my_cursorline_preset)
```
