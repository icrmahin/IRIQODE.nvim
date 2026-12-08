# IRIQODE.nvim

**A spectral dark colorscheme for Neovim.**

IRIQODE brings the current IRIQODE 0.3.0 visual system to Neovim: neutral-black editor and workbench layers, white-neutral UI, and the original spectral syntax palette. Syntax mappings remain unchanged.

## Preview palette

| Role | Color |
|---|---|
| Editor background | `#121111` |
| Base workbench | `#131211` |
| Secondary surface | `#141414` |
| Elevated surface | `#181818` |
| White-alpha border equivalent | `#4A4949` |
| Editor text selection | `#302F2C` |
| Popup/list selection | `#2A2926` |
| UI foreground | `#FCFCFC` |
| Local variables | `#FF806B` |
| Parameters | `#F39A86` |
| Properties | `#E995B9` |
| Constants | `#C18BDF` |
| Keywords | `#A58BFF` |
| Functions | `#72C9FF` |
| Types | `#64D9DC` |
| Numbers | `#F2B879` |
| Comments | `#737C8D` |

## Requirements

- Neovim 0.9.0 or newer
- True-color capable terminal
- No plugin dependencies

The colorscheme enables `termguicolors` and sets the 16 terminal ANSI colors.

## Installation

### lazy.nvim / LazyVim

Create `lua/plugins/iriqode.lua` in your Neovim configuration:

```lua
return {
  {
    "icrmahin/IRIQODE.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("iriqode")
    end,
  },
}
```

Run `:Lazy sync`, then restart Neovim.

### packer.nvim

```lua
use({
  "icrmahin/IRIQODE.nvim",
  config = function()
    vim.cmd.colorscheme("iriqode")
  end,
})
```


## LazyVim icon integration

IRIQODE reuses the same file-name, extension, and purpose-specific folder mappings as the VS Code icon theme. Terminal Neovim cannot render the original SVG artwork as normal file-list icons, so this integration translates the IRIQODE taxonomy into colored Nerd Font glyph equivalents and preserves the purpose-based folder colors.

Create `lua/plugins/iriqode.lua` in your LazyVim configuration:

```lua
return {
  {
    "icrmahin/IRIQODE.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("iriqode").setup()
      vim.cmd.colorscheme("iriqode")
    end,
  },
  {
    "nvim-mini/mini.icons",
    optional = true,
    opts = function(_, opts)
      return require("iriqode.icons").apply_mini_icons(opts)
    end,
  },
  {
    "nvim-tree/nvim-web-devicons",
    optional = true,
    opts = function(_, opts)
      return require("iriqode.icons").apply_web_devicons(opts)
    end,
  },
}
```

LazyVim's default `mini.icons` provider receives IRIQODE filename, extension, and directory mappings. The optional `nvim-web-devicons` override supports plugins using that API. A Nerd Font is required.


## Configuration

IRIQODE works without configuration. Set `vim.g.iriqode_config` before loading the colorscheme to customize it:

```lua
vim.g.iriqode_config = {
  transparent = false,
  terminal_colors = true,
  overrides = {
    -- Example: make strings italic.
    String = { italic = true },
  },
}

vim.cmd.colorscheme("iriqode")
```

Options:

| Option | Default | Description |
|---|---:|---|
| `transparent` | `false` | Removes the background from the editor's main canvas and line-number/sign columns. |
| `terminal_colors` | `true` | Sets `terminal_color_0` through `terminal_color_15`. |
| `overrides` | `{}` | Applies custom Neovim highlight definitions after the built-in palette. |

You can also reapply the theme programmatically:

```lua
require("iriqode").setup({
  overrides = {
    CursorLine = { bg = "#141414" },
  },
})
```

## Highlight coverage

- Core Neovim UI: editor, windows, floats, menus, search, selection, folds, messages, and status/tab lines.
- Syntax groups: classic Vim syntax and modern Tree-sitter captures.
- Semantic tokens: common LSP token types and modifiers.
- Diagnostics: signs, virtual text, floating messages, and undercurl styles.
- Git and diff groups.
- Common plugin surfaces: Telescope, nvim-tree, neo-tree, which-key, Noice, nvim-cmp, blink.cmp, Lazy, Mason, Snacks, lualine, and mini.statusline.

Plugin highlight groups are defined when the theme loads; plugins remain optional.

## Design parity

The Neovim port follows the current VS Code IRIQODE 0.3.0 neutral-black workbench: editor `#121111`, base `#131211`, secondary `#141414`, and elevated UI `#181818`. Neovim highlight groups use opaque neutral gray `#4A4949` to approximate VS Code's translucent white separators. Editor text selections use `#302F2C`; popup and list selections use `#2A2926`. The cursor and line-number colors are explicitly composited to match the VS Code values. Syntax and terminal ANSI palettes remain unchanged. Exact token coverage can differ by parser, language server, and plugin. Terminal window decorations, tab bars, and title bars belong to the terminal emulator or external UI and are outside a Neovim colorscheme's control.

## Development

Run the headless smoke test:

```bash
nvim --headless -u NONE -i NONE -c "lua dofile('tests/smoke.lua')"
```

The test loads the colorscheme, checks key semantic groups and terminal colors, then verifies transparency and custom overrides.

## Project

- VS Code theme: [IRIQODE](https://github.com/icrmahin/IRIQODE)
- Neovim theme: [IRIQODE.nvim](https://github.com/icrmahin/IRIQODE.nvim)
- Zed theme: [IRIQODE-zed](https://github.com/icrmahin/IRIQODE-zed)

## License

All rights reserved. See [LICENSE](LICENSE).
