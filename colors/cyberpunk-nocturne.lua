-- Cyberpunk Nocturne
-- Extreme Edition

vim.opt.termguicolors = true
vim.g.colors_name = "cyberpunk-nocturne"

local c = {
  bg       = "#090512",
  bg_dark  = "#11091F",
  bg_float = "#1C1030",
  bg_sel   = "#291640",
  border   = "#49205F",

  fg       = "#F4E9FF",
  muted    = "#8E7BAA",
  comment  = "#79658F",

  pink     = "#FF3DAB",
  pink2    = "#FF70C5",
  magenta  = "#E52B91",
  purple   = "#7629B8",
  violet   = "#A64DFF",

  blue     = "#35C8FF",
  cyan     = "#75E6FF",
  red      = "#FF365E",
  green    = "#55F5A5",
  orange   = "#FFBD59",
}

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

local groups = {
  Normal          = { fg = c.fg, bg = c.bg },
  NormalFloat     = { fg = c.fg, bg = c.bg_float },
  NormalNC        = { fg = c.fg, bg = c.bg },
  Cursor          = { fg = c.bg, bg = c.pink },
  CursorLine      = { bg = c.bg_dark },
  CursorLineNr    = { fg = c.pink, bold = true },
  LineNr          = { fg = c.muted },
  SignColumn      = { bg = c.bg },

  Visual          = { bg = c.bg_sel },
  Search          = { fg = c.bg, bg = c.pink },
  IncSearch       = { fg = c.bg, bg = c.cyan },
  MatchParen      = { fg = c.pink2, bold = true, underline = true },

  Comment         = { fg = c.comment, italic = true },
  Constant        = { fg = c.orange },
  String          = { fg = c.green },
  Character       = { fg = c.green },
  Number          = { fg = c.orange },
  Boolean         = { fg = c.orange, bold = true },

  Identifier      = { fg = c.blue },
  Function        = { fg = c.magenta, bold = true },
  Statement       = { fg = c.pink, bold = true },
  Conditional     = { fg = c.pink, bold = true },
  Repeat          = { fg = c.pink },
  Operator        = { fg = c.pink2 },
  Keyword         = { fg = c.pink, bold = true },
  Type            = { fg = c.violet },
  Structure       = { fg = c.violet },
  Special         = { fg = c.cyan },
  PreProc         = { fg = c.magenta },
  Todo            = { fg = c.bg, bg = c.orange, bold = true },

  DiagnosticError = { fg = c.red },
  DiagnosticWarn  = { fg = c.orange },
  DiagnosticInfo  = { fg = c.blue },
  DiagnosticHint  = { fg = c.cyan },

  Pmenu           = { fg = c.fg, bg = c.bg_float },
  PmenuSel        = { fg = c.bg, bg = c.pink, bold = true },
  PmenuSbar       = { bg = c.bg_sel },
  PmenuThumb      = { bg = c.violet },

  WinSeparator    = { fg = c.border },
  VertSplit       = { fg = c.border },
  StatusLine      = { fg = c.fg, bg = c.bg_float },
  StatusLineNC    = { fg = c.muted, bg = c.bg_dark },
  Folded          = { fg = c.violet, bg = c.bg_dark },
}

for group, opts in pairs(groups) do
  vim.api.nvim_set_hl(0, group, opts)
end

-- Treesitter
local treesitter = {
  ["@keyword"]          = groups.Keyword,
  ["@function"]         = groups.Function,
  ["@function.call"]    = groups.Function,
  ["@method"]           = groups.Function,
  ["@variable"]         = groups.Identifier,
  ["@variable.builtin"] = { fg = c.cyan },
  ["@type"]             = groups.Type,
  ["@type.builtin"]     = { fg = c.violet, italic = true },
  ["@string"]           = groups.String,
  ["@number"]           = groups.Number,
  ["@constant"]         = groups.Constant,
  ["@operator"]         = groups.Operator,
  ["@comment"]          = groups.Comment,
  ["@property"]         = { fg = c.cyan },
  ["@punctuation"]      = { fg = c.pink2 },
  ["@tag"]              = { fg = c.magenta },
  ["@attribute"]        = { fg = c.violet },
}

for group, opts in pairs(treesitter) do
  vim.api.nvim_set_hl(0, group, opts)
end

-- Git signs
vim.api.nvim_set_hl(0, "GitSignsAdd", { fg = c.green })
vim.api.nvim_set_hl(0, "GitSignsChange", { fg = c.blue })
vim.api.nvim_set_hl(0, "GitSignsDelete", { fg = c.red })

-- Telescope
vim.api.nvim_set_hl(0, "TelescopeNormal", { fg = c.fg, bg = c.bg_float })
vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = c.violet, bg = c.bg_float })
vim.api.nvim_set_hl(0, "TelescopeSelection", { fg = c.pink, bg = c.bg_sel, bold = true })
