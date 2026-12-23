-- Pi Roam's own look (its theme without a plugin): neutral greys, one blue accent, and the
-- colors its code blocks use. The values are its design tokens as hex, dark and light;
-- 'background' picks one.
local palettes = {
  dark = {
    canvas = '#1b1b1b', surface = '#161616',
    fill = '#2e2e2e', fill_hover = '#353535', fill_active = '#3c3c3c',
    border = '#464646', line = '#919191',
    text = '#f6f6f6', dim = '#ababab', code = '#c6c6c6',
    blue = '#78b5d4', red = '#e89089', green = '#75be95',
    yellow = '#d6a22f', violet = '#afa1dd', cyan = '#6cbac1',
    blue_bg = '#1e313b', blue_bg_strong = '#23404f',
    red_bg = '#442321', green_bg = '#1f3328', yellow_bg = '#3b2b0c',
    primary = '#2a6581', on_primary = '#f6f6f6',
  },
  light = {
    canvas = '#fcfcfc', surface = '#f9f9f9',
    fill = '#eeeeee', fill_hover = '#e8e8e8', fill_active = '#e2e2e2',
    border = '#e2e2e2', line = '#777777',
    text = '#111111', dim = '#5e5e5e', code = '#464646',
    blue = '#2a6581', red = '#a42c2d', green = '#2e6c4c',
    yellow = '#795805', violet = '#6646a9', cyan = '#27696e',
    blue_bg = '#eaeff1', blue_bg_strong = '#dbe4ea',
    red_bg = '#f2ecec', green_bg = '#eaefec', yellow_bg = '#f7edda',
    primary = '#2a6581', on_primary = '#f6f6f6',
  },
}

vim.cmd.highlight('clear')
vim.g.colors_name = 'pi-roam'
local p = palettes[vim.o.background] or palettes.dark

local groups = {
  -- Editor
  Normal = { fg = p.code, bg = p.canvas },
  NormalFloat = { fg = p.code, bg = p.surface },
  FloatBorder = { fg = p.border, bg = p.surface },
  FloatTitle = { fg = p.text, bg = p.surface, bold = true },
  FloatFooter = { fg = p.dim, bg = p.surface },
  Cursor = { fg = p.canvas, bg = p.text },
  CursorLine = { bg = p.fill },
  CursorColumn = { bg = p.fill },
  ColorColumn = { bg = p.surface },
  LineNr = { fg = p.line },
  CursorLineNr = { fg = p.text, bold = true },
  SignColumn = { bg = p.canvas },
  FoldColumn = { fg = p.line, bg = p.canvas },
  Folded = { fg = p.dim, bg = p.fill },
  WinSeparator = { fg = p.border },
  EndOfBuffer = { fg = p.border },
  NonText = { fg = p.border },
  Whitespace = { fg = p.border },
  SpecialKey = { fg = p.line },
  Conceal = { fg = p.dim },
  Visual = { bg = p.blue_bg_strong },
  Search = { fg = p.text, bg = p.yellow_bg },
  IncSearch = { fg = p.canvas, bg = p.yellow },
  CurSearch = { link = 'IncSearch' },
  Substitute = { link = 'IncSearch' },
  MatchParen = { fg = p.text, bg = p.fill_active, bold = true },
  QuickFixLine = { bg = p.blue_bg },
  Directory = { fg = p.blue },
  Title = { fg = p.blue, bold = true },

  -- Bars, menus, messages
  StatusLine = { fg = p.text, bg = p.fill },
  StatusLineNC = { fg = p.dim, bg = p.surface },
  TabLine = { fg = p.dim, bg = p.surface },
  TabLineFill = { bg = p.surface },
  TabLineSel = { fg = p.text, bg = p.canvas, bold = true },
  WinBar = { fg = p.text, bg = p.canvas, bold = true },
  WinBarNC = { fg = p.dim, bg = p.canvas },
  Pmenu = { fg = p.code, bg = p.surface },
  PmenuSel = { fg = p.text, bg = p.fill_active },
  PmenuKind = { fg = p.dim, bg = p.surface },
  PmenuExtra = { fg = p.dim, bg = p.surface },
  PmenuMatch = { fg = p.blue, bold = true },
  PmenuMatchSel = { fg = p.blue, bold = true },
  PmenuSbar = { bg = p.fill },
  PmenuThumb = { bg = p.line },
  WildMenu = { link = 'PmenuSel' },
  ModeMsg = { fg = p.dim },
  MoreMsg = { fg = p.blue },
  Question = { fg = p.blue },
  ErrorMsg = { fg = p.red },
  WarningMsg = { fg = p.yellow },

  -- Code, by the roles of Pi's code blocks; treesitter's groups link to these
  Comment = { fg = p.dim, italic = true },
  Delimiter = { fg = p.dim },
  Operator = { fg = p.dim },
  Keyword = { fg = p.blue },
  Statement = { fg = p.blue },
  PreProc = { fg = p.blue },
  Function = { fg = p.yellow },
  Identifier = { fg = p.cyan },
  String = { fg = p.red },
  Number = { fg = p.green },
  Constant = { fg = p.green },
  Type = { fg = p.violet },
  Special = { fg = p.violet },
  Todo = { fg = p.yellow, bold = true },
  Error = { fg = p.red },
  Underlined = { fg = p.blue, underline = true },
  ['@variable'] = { fg = p.cyan },
  ['@variable.builtin'] = { fg = p.blue },
  ['@variable.member'] = { fg = p.code },
  ['@property'] = { fg = p.code },
  ['@constructor'] = { fg = p.violet },
  ['@tag'] = { fg = p.blue },
  ['@tag.attribute'] = { fg = p.yellow },
  ['@markup.heading'] = { fg = p.text, bold = true },
  ['@markup.link'] = { fg = p.blue },
  ['@markup.raw'] = { fg = p.code, bg = p.fill },
  ['@markup.quote'] = { fg = p.dim },
  ['@markup.list'] = { fg = p.dim },

  -- Diffs; Added and Removed also feed init.lua's Neogit and Diffview colors
  Added = { fg = p.green },
  Changed = { fg = p.yellow },
  Removed = { fg = p.red },
  DiffAdd = { bg = p.green_bg },
  DiffChange = { bg = p.yellow_bg },
  DiffDelete = { fg = p.red, bg = p.red_bg },
  DiffText = { fg = p.text, bg = p.blue_bg_strong, bold = true },
}

for name, color in pairs({ Error = p.red, Warn = p.yellow, Info = p.blue, Hint = p.dim, Ok = p.green }) do
  groups['Diagnostic' .. name] = { fg = color }
  groups['DiagnosticUnderline' .. name] = { sp = color, undercurl = true }
end
for name, color in pairs({ Bad = p.red, Cap = p.yellow, Rare = p.violet, Local = p.cyan }) do
  groups['Spell' .. name] = { sp = color, undercurl = true }
end

for name, spec in pairs(groups) do vim.api.nvim_set_hl(0, name, spec) end

-- :terminal
local ansi = { p.fill, p.red, p.green, p.yellow, p.blue, p.violet, p.cyan, p.code }
for i, color in ipairs(ansi) do
  vim.g['terminal_color_' .. (i - 1)] = color
  vim.g['terminal_color_' .. (i + 7)] = color
end
vim.g.terminal_color_8 = p.line
vim.g.terminal_color_15 = p.text
