vim.opt.runtimepath:prepend(vim.fn.getcwd())

vim.cmd.colorscheme("iriqode")

assert(vim.g.colors_name == "iriqode", "colorscheme name was not set")

local function get_hl(name)
  return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local normal = get_hl("Normal")
assert(normal.bg == tonumber("121111", 16), "Normal background does not match IRIQODE")

local float = get_hl("NormalFloat")
assert(float.bg == tonumber("181818", 16), "Float surface is not layered")

local separator = get_hl("WinSeparator")
assert(separator.fg == tonumber("4A4949", 16), "Separator color is not neutral white-blended gray")

local visual = get_hl("Visual")
assert(visual.bg == tonumber("302F2C", 16), "Editor selection surface is incorrect")

local popup_selection = get_hl("PmenuSel")
assert(popup_selection.bg == tonumber("2A2926", 16), "Popup selection surface is incorrect")
assert(popup_selection.fg == tonumber("FCFCFC", 16), "Popup selection foreground is incorrect")

local float_border = get_hl("FloatBorder")
assert(float_border.fg == tonumber("4A4949", 16), "Floating-window border is not the neutral RGBA blend")

local parameter = get_hl("@variable.parameter")
assert(parameter.fg == tonumber("F39A86", 16), "Tree-sitter parameter color is incorrect")

local property = get_hl("@property")
assert(property.fg == tonumber("E995B9", 16), "Tree-sitter property color is incorrect")

local local_variable = get_hl("@variable")
assert(local_variable.fg == tonumber("FF806B", 16), "Tree-sitter variable syntax color changed")

local keyword = get_hl("@keyword")
assert(keyword.fg == tonumber("A58BFF", 16), "Tree-sitter keyword syntax color changed")

assert(vim.g.terminal_color_0 == "#252936", "terminal ANSI black is incorrect")
assert(vim.g.terminal_color_15 == "#FFFFFF", "terminal ANSI bright white is incorrect")

require("iriqode").setup({
  transparent = true,
  terminal_colors = false,
  overrides = {
    String = { italic = true },
  },
})

local transparent_normal = get_hl("Normal")
assert(transparent_normal.bg == nil, "transparent mode did not clear the editor background")

local string_hl = get_hl("String")
assert(string_hl.italic == true, "custom highlight override was not applied")

print("IRIQODE.nvim smoke test passed")
vim.cmd("qa!")
