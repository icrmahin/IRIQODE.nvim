# IRIQODE.nvim

**A spectral dark colorscheme for Neovim.**

IRIQODE brings the IRIQODE editor palette to Neovim: a quiet near-black workspace with a deliberate spectrum of coral, rose, pink, violet, indigo, blue, and cyan. Syntax colors carry semantic meaning; interface surfaces stay restrained.

## Preview palette

| Role | Color |
|---|---|
| Editor background | `#090B10` |
| Base surface | `#11151D` |
| Elevated surface | `#171C26` |
| Border | `#252936` |
| Foreground | `#E8EAF0` |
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
    CursorLine = { bg = "#171C26" },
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

The Neovim port follows the same palette and semantic intent as the VS Code IRIQODE theme. Exact token coverage can differ by parser, language server, and plugin. Terminal window decorations, tab bars, and title bars belong to the terminal emulator or external UI and are outside a Neovim colorscheme's control.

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
