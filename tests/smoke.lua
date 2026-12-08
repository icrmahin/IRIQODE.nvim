vim.opt.runtimepath:prepend(vim.fn.getcwd())

vim.cmd.colorscheme("iriqode")

assert(vim.g.colors_name == "iriqode", "colorscheme name was not set")

local function get_hl(name)
  return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local normal = get_hl("Normal")
assert(normal.bg == tonumber("121111", 16), "Normal background does not match IRIQODE")

local cursor = get_hl("Cursor")
assert(cursor.bg == tonumber("FCFCFC", 16), "Cursor color does not match VS Code")

local line_number = get_hl("LineNr")
assert(line_number.fg == tonumber("707070", 16), "Line number alpha color is not composited correctly")

local active_line_number = get_hl("CursorLineNr")
assert(active_line_number.fg == tonumber("FCFCFC", 16), "Active line number does not match VS Code")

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

local keyword_type = get_hl("@keyword.type")
assert(keyword_type.fg == tonumber("A58BFF", 16), "Type keyword does not match VS Code")

local keyword_default = get_hl("@keyword.default")
assert(keyword_default.fg == tonumber("E995B9", 16), "Default keyword does not match VS Code")

local heading_one = get_hl("@markup.heading.1")
assert(heading_one.fg == tonumber("73AFFF", 16), "Markdown heading does not match VS Code")

local icon_pack = require("iriqode.icons")
local mini_icons = icon_pack.mini_icons()
assert(mini_icons.extension.dart and mini_icons.extension.dart.glyph, "IRIQODE Dart icon mapping is missing")
assert(mini_icons.file[".gitignore"] and mini_icons.file[".gitignore"].glyph, "IRIQODE filename icon mapping is missing")
assert(mini_icons.directory.src and mini_icons.directory.src.glyph, "IRIQODE source-folder mapping is missing")
assert(get_hl(mini_icons.extension.dart.hl).fg ~= nil, "IRIQODE file icon highlight is missing")
assert(get_hl(mini_icons.directory.src.hl).fg == tonumber("E72100", 16), "IRIQODE source-folder color is incorrect")

local devicons = icon_pack.web_devicons()
assert(devicons.override_by_extension.dart and devicons.override_by_extension.dart.icon, "nvim-web-devicons extension mapping is missing")
assert(devicons.override_by_filename[".gitignore"] and devicons.override_by_filename[".gitignore"].icon, "nvim-web-devicons filename mapping is missing")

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
