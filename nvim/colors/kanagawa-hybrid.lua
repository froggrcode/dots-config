-- colors/kanagawa-hybrid.lua
-- Your custom Kanagawa-Dragon hybrid colorscheme for Neovim.
--
-- Any file in a `colors/` folder is a colorscheme: `:colorscheme kanagawa-hybrid`
-- loads it, and it shows up in the <leader>fc picker.
--
-- The colors are NOT written here: they are read from the same palette file
-- your window manager uses (~/.config/oxwm/kanagawa_hybrid.lua), so changing
-- a hex value there changes nvim too. Extra shades (cursor line, selection,
-- popup background...) are mixed automatically from that palette.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "kanagawa-hybrid"

----------------------------------------------------------------------
-- 1. PALETTE (shared file, with a built-in copy as a safety net)
----------------------------------------------------------------------
local ok, p = pcall(dofile, vim.fn.expand("~/.config/oxwm/kanagawa_hybrid.lua"))
if not ok or type(p) ~= "table" then
  p = {
    bg = "#101012", fg = "#c5c9c5", grey = "#727169",
    red = "#c34043", green = "#76946a", cyan = "#6a9589",
    blue = "#7e9cd8", purple = "#957fb8",
    light_blue = "#7fb4ca", lavender = "#938aa9",
    yellow = "#c0a36e", orange = "#ffa066", bright_red = "#ff5d62",
  }
end

----------------------------------------------------------------------
-- 2. COLOR MIXING: mix(a, b, t) returns a color between a (t=0) and b (t=1)
----------------------------------------------------------------------
local function rgb(hex)
  hex = hex:gsub("#", "")
  return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
end

local function mix(a, b, t)
  local ar, ag, ab = rgb(a)
  local br, bgc, bb = rgb(b)
  return string.format("#%02x%02x%02x",
    math.floor(ar + (br - ar) * t + 0.5),
    math.floor(ag + (bgc - ag) * t + 0.5),
    math.floor(ab + (bb - ab) * t + 0.5))
end

-- Derived shades, all computed from your palette
local alt    = mix(p.bg, p.fg, 0.05)      -- cursor line, status line, floats
local sel    = mix(p.bg, p.blue, 0.25)    -- visual selection, popup selection
local border = mix(p.bg, p.fg, 0.18)      -- borders, separators
local dim    = mix(p.bg, p.fg, 0.25)      -- invisible characters

local function hl(group, spec) vim.api.nvim_set_hl(0, group, spec) end

----------------------------------------------------------------------
-- 3. EDITOR UI
----------------------------------------------------------------------
hl("Normal",       { fg = p.fg, bg = p.bg })
hl("NormalNC",     { link = "Normal" })
hl("NormalFloat",  { fg = p.fg, bg = alt })
hl("FloatBorder",  { fg = border, bg = alt })
hl("FloatTitle",   { fg = p.blue, bg = alt, bold = true })
hl("CursorLine",   { bg = alt })
hl("CursorLineNr", { fg = p.yellow, bold = true })
hl("LineNr",       { fg = p.grey })
hl("SignColumn",   { fg = p.grey, bg = p.bg })
hl("ColorColumn",  { bg = alt })
hl("Visual",       { bg = sel })
hl("VisualNOS",    { bg = sel })
hl("Search",       { fg = p.fg, bg = mix(p.bg, p.yellow, 0.35) })
hl("CurSearch",    { fg = p.bg, bg = p.orange })
hl("IncSearch",    { fg = p.bg, bg = p.orange })
hl("MatchParen",   { fg = p.orange, bold = true })
hl("Folded",       { fg = p.grey, bg = alt })
hl("FoldColumn",   { fg = p.grey })
hl("WinSeparator", { fg = border })
hl("VertSplit",    { link = "WinSeparator" })
hl("StatusLine",   { fg = p.fg, bg = alt })
hl("StatusLineNC", { fg = p.grey, bg = alt })
hl("TabLine",      { fg = p.grey, bg = alt })
hl("TabLineSel",   { fg = p.fg, bg = p.bg, bold = true })
hl("TabLineFill",  { bg = alt })
hl("Pmenu",        { fg = p.fg, bg = alt })
hl("PmenuSel",     { bg = sel, bold = true })
hl("PmenuSbar",    { bg = alt })
hl("PmenuThumb",   { bg = p.grey })
hl("MsgArea",      { fg = p.fg })
hl("ModeMsg",      { fg = p.yellow })
hl("MoreMsg",      { fg = p.green })
hl("Question",     { fg = p.green })
hl("ErrorMsg",     { fg = p.bright_red })
hl("WarningMsg",   { fg = p.orange })
hl("Title",        { fg = p.blue, bold = true })
hl("Directory",    { fg = p.blue })
hl("NonText",      { fg = dim })
hl("EndOfBuffer",  { fg = p.bg })
hl("Whitespace",   { fg = dim })
hl("SpecialKey",   { fg = dim })
hl("Conceal",      { fg = p.grey })
hl("WildMenu",     { bg = sel })

----------------------------------------------------------------------
-- 4. SYNTAX (treesitter groups fall back to these automatically)
----------------------------------------------------------------------
hl("Comment",      { fg = p.grey, italic = true })
hl("Constant",     { fg = p.orange })
hl("String",       { fg = p.green })
hl("Character",    { fg = p.green })
hl("Number",       { fg = p.orange })
hl("Boolean",      { fg = p.orange })
hl("Float",        { link = "Number" })
hl("Identifier",   { fg = p.fg })
hl("Function",     { fg = p.blue })
hl("Statement",    { fg = p.purple })
hl("Operator",     { fg = p.yellow })
hl("Keyword",      { fg = p.purple })
hl("PreProc",      { fg = p.red })
hl("Type",         { fg = p.cyan })
hl("Special",      { fg = p.light_blue })
hl("Delimiter",    { fg = p.lavender })
hl("Underlined",   { fg = p.light_blue, underline = true })
hl("Todo",         { fg = p.bg, bg = p.yellow, bold = true })
hl("Error",        { fg = p.bright_red })

hl("@variable",           { fg = p.fg })
hl("@variable.builtin",   { fg = p.red })
hl("@variable.parameter", { fg = p.lavender })
hl("@constructor",        { fg = p.cyan })
hl("@string.escape",      { fg = p.light_blue })
hl("@punctuation.bracket",   { fg = p.lavender })
hl("@punctuation.delimiter", { fg = p.lavender })

----------------------------------------------------------------------
-- 5. DIAGNOSTICS, LSP, GIT DIFF
----------------------------------------------------------------------
local diag = {
  Error = p.bright_red, Warn = p.orange, Info = p.light_blue,
  Hint = p.cyan, Ok = p.green,
}
for name, color in pairs(diag) do
  hl("Diagnostic" .. name,            { fg = color })
  hl("DiagnosticVirtualText" .. name, { fg = color, bg = mix(p.bg, color, 0.10) })
  hl("DiagnosticUnderline" .. name,   { sp = color, undercurl = true })
end

hl("LspReferenceText",  { bg = sel })
hl("LspReferenceRead",  { bg = sel })
hl("LspReferenceWrite", { bg = sel, underline = true })
hl("LspInlayHint",      { fg = p.grey, bg = alt })

hl("DiffAdd",    { bg = mix(p.bg, p.green, 0.20) })
hl("DiffChange", { bg = mix(p.bg, p.blue, 0.20) })
hl("DiffDelete", { fg = p.red, bg = mix(p.bg, p.red, 0.20) })
hl("DiffText",   { bg = mix(p.bg, p.blue, 0.40) })
hl("Added",      { fg = p.green })
hl("Changed",    { fg = p.blue })
hl("Removed",    { fg = p.red })

hl("SpellBad",   { sp = p.red, undercurl = true })
hl("SpellCap",   { sp = p.yellow, undercurl = true })

----------------------------------------------------------------------
-- 6. PLUGINS
----------------------------------------------------------------------
hl("TelescopeNormal",      { link = "NormalFloat" })
hl("TelescopeBorder",      { link = "FloatBorder" })
hl("TelescopeMatching",    { fg = p.orange, bold = true })
hl("TelescopePromptPrefix",{ fg = p.blue })
hl("CmpItemAbbrMatch",      { fg = p.blue, bold = true })
hl("CmpItemAbbrMatchFuzzy", { fg = p.blue, bold = true })
hl("CmpItemAbbrDeprecated", { fg = p.grey, strikethrough = true })
hl("CmpItemMenu",           { fg = p.grey })

----------------------------------------------------------------------
-- 7. :terminal colors
----------------------------------------------------------------------
local term = {
  p.bg, p.red, p.green, p.yellow, p.blue, p.purple, p.cyan, p.fg,
  p.grey, p.bright_red, p.green, p.orange, p.light_blue, p.lavender, p.cyan, p.fg,
}
for i, color in ipairs(term) do vim.g["terminal_color_" .. (i - 1)] = color end
