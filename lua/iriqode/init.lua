local M = {}

local palette = require("iriqode.palette")
local highlights = require("iriqode.highlights")

local defaults = {
  transparent = false,
  terminal_colors = true,
  overrides = {},
}

local function apply_overrides(groups, overrides)
  for name, spec in pairs(overrides or {}) do
    if type(spec) == "table" then
      groups[name] = vim.tbl_deep_extend("force", groups[name] or {}, spec)
    end
  end
end

local function set_terminal_colors()
  for index, color in ipairs(palette.terminal) do
    vim.g["terminal_color_" .. (index - 1)] = color
  end
end

function M.setup(opts)
  opts = vim.tbl_deep_extend("force", {}, defaults, opts or {})

  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "iriqode"

  local groups = highlights.build(palette)

  if opts.transparent then
    local transparent_groups = {
      "Normal",
      "NormalNC",
      "SignColumn",
      "EndOfBuffer",
      "LineNr",
      "FoldColumn",
    }

    for _, name in ipairs(transparent_groups) do
      groups[name].bg = "NONE"
    end
  end

  apply_overrides(groups, opts.overrides)

  for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
  end

  if opts.terminal_colors then
    set_terminal_colors()
  end
end

return M
