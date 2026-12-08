local colors = {
  -- Workbench foundation.
  bg = "#121111",
  base = "#131211",
  line_number = "#707070", -- VS Code #FCFCFC66 composited over #121111
  surface = "#141414",
  elevated = "#181818",
  border = "#4A4949", -- opaque blend of VS Code #FCFCFC3D over #121111
  editor_selection = "#302F2C",
  selection = "#2A2926",

  -- Foreground hierarchy.
  fg = "#FCFCFC",
  ui_soft = "#D7D7D7",
  ui_muted = "#8A8A8A",
  fg_soft = "#C5CAD6",
  fg_muted = "#AEB6C5",
  muted = "#737C8D",
  disabled = "#626B7B",

  -- IRIQODE spectral syntax palette.
  coral = "#FF806B",
  rose = "#F39A86",
  pink = "#E995B9",
  string = "#E6A5C7",
  violet = "#C18BDF",
  keyword = "#A58BFF",
  indigo = "#9294F5",
  blue = "#73AFFF",
  function_blue = "#72C9FF",
  cyan = "#64D3DB",
  type_cyan = "#64D9DC",
  amber = "#F2B879",
  jsx = "#FF8B75",

  -- Semantic states.
  red = "#FF6B78",
  green = "#A7D7A8",
}

colors.terminal = {
  "#252936", -- black
  "#FF806B", -- red
  "#64D3DB", -- green
  "#F2B879", -- yellow
  "#73AFFF", -- blue
  "#C18BDF", -- magenta
  "#64D3DB", -- cyan
  "#E8EAF0", -- white
  "#737C8D", -- bright black
  "#FF9A91", -- bright red
  "#8BE3D8", -- bright green
  "#FFD09A", -- bright yellow
  "#9CC8FF", -- bright blue
  "#D8A8F0", -- bright magenta
  "#91E7EA", -- bright cyan
  "#FFFFFF", -- bright white
}

return colors
