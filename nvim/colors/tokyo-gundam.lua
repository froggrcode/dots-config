-- colors/tokyo-gundam.lua
-- Customized Tokyo Night - Gundam Hangar hybrid colorscheme for Neovim.
-- Maps deep hangar slate shadows with cobalt, crimson, V-fin gold, and visor green accents.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "tokyo-gundam"

----------------------------------------------------------------------
-- 1. PALETTE (shared file link with custom fallback)
----------------------------------------------------------------------
local ok, p = pcall(dofile, vim.fn.expand("~/.config/dwm/tokyo_gundam.lua"))
if not ok or type(p) ~= "table" then
    p = {
        -- Hangar Shadow Bases
        bg           = "#13141f", -- Deep hangar shadow base
        fg           = "#dce4f2", -- Lit white leg armor
        grey         = "#565f89", -- Muted steel tower shadows

        -- Gundam Armor & Visor Extractions
        red          = "#c8372d", -- Chest armor crimson
        bright_red   = "#e04f44", -- Highlighted red warning/cursor search
        green        = "#39d98a", -- Glowing emerald optical visor
        bright_green = "#5ce6a3", -- Bright visor highlight
        cyan         = "#7ec4e6", -- Hangar steam and spotlight glow
        light_blue   = "#9ad8f5", -- Icy mist highlight
        blue         = "#3c76d2", -- Shoulder pauldron cobalt blue
        lavender     = "#7aa2f7", -- Periwinkle Tokyo Night bridge
        purple       = "#9d7cd8", -- Deep shadow violet
        yellow       = "#f5b82e", -- V-fin and collar vent gold
        orange       = "#ff9e64", -- Thruster/warm accent
    }
end

----------------------------------------------------------------------
-- 2. COLOR MIXING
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

-- Balanced Hangar derivations
local alt    = "#1e2130"               -- Elevated steel panel surface
local sel    = mix(p.bg, p.blue, 0.25) -- Cobalt-tinted visual selection
local border = "#292e42"               -- Crisp structural UI frame
local dim    = mix(p.bg, p.fg, 0.18)   -- Subtle indent/whitespace guides

local function hl(group, spec) vim.api.nvim_set_hl(0, group, spec) end

----------------------------------------------------------------------
-- 3. EDITOR UI
----------------------------------------------------------------------
hl("Normal", { fg = p.fg, bg = p.bg })
hl("NormalNC", { link = "Normal" })
hl("NormalFloat", { fg = p.fg, bg = alt })
hl("FloatBorder", { fg = p.cyan, bg = alt })
hl("FloatTitle", { fg = p.yellow, bg = alt, bold = true })
hl("CursorLine", { bg = alt })
hl("CursorLineNr", { fg = p.green, bold = true })
hl("LineNr", { fg = p.grey })
hl("SignColumn", { fg = p.grey, bg = p.bg })
hl("ColorColumn", { bg = alt })
hl("Visual", { bg = sel })
hl("VisualNOS", { bg = sel })
hl("Search", { fg = p.fg, bg = mix(p.bg, p.blue, 0.45) })
hl("CurSearch", { fg = p.bg, bg = p.yellow, bold = true })
hl("IncSearch", { fg = p.bg, bg = p.yellow, bold = true })
hl("MatchParen", { fg = p.green, bold = true, underline = true })
hl("Folded", { fg = p.grey, bg = alt })
hl("FoldColumn", { fg = p.grey })
hl("WinSeparator", { fg = border })
hl("VertSplit", { link = "WinSeparator" })
hl("StatusLine", { fg = p.fg, bg = alt })
hl("StatusLineNC", { fg = p.grey, bg = alt })
hl("TabLine", { fg = p.grey, bg = alt })
hl("TabLineSel", { fg = p.fg, bg = p.blue, bold = true })
hl("TabLineFill", { bg = "#10111a" })
hl("Pmenu", { fg = p.fg, bg = alt })
hl("PmenuSel", { bg = sel, bold = true })
hl("PmenuSbar", { bg = alt })
hl("PmenuThumb", { bg = p.blue })
hl("MsgArea", { fg = p.fg })
hl("ModeMsg", { fg = p.cyan })
hl("MoreMsg", { fg = p.green })
hl("Question", { fg = p.green })
hl("ErrorMsg", { fg = p.bright_red })
hl("WarningMsg", { fg = p.yellow })
hl("Title", { fg = p.blue, bold = true })
hl("Directory", { fg = p.blue })
hl("NonText", { fg = dim })
hl("EndOfBuffer", { fg = p.bg })
hl("Whitespace", { fg = dim })
hl("SpecialKey", { fg = dim })
hl("Conceal", { fg = p.grey })
hl("WildMenu", { bg = sel })

----------------------------------------------------------------------
-- 4. SYNTAX
----------------------------------------------------------------------
hl("Comment", { fg = p.grey, italic = true })
hl("Constant", { fg = p.orange })
hl("String", { fg = p.green })
hl("Character", { fg = p.bright_green })
hl("Number", { fg = p.orange })
hl("Boolean", { fg = p.orange })
hl("Float", { link = "Number" })
hl("Identifier", { fg = p.fg })
hl("Function", { fg = p.blue })
hl("Statement", { fg = p.red })
hl("Operator", { fg = p.cyan })
hl("Keyword", { fg = p.red })
hl("PreProc", { fg = p.purple })
hl("Type", { fg = p.yellow })
hl("Special", { fg = p.cyan })
hl("Delimiter", { fg = p.lavender })
hl("Underlined", { fg = p.light_blue, underline = true })
hl("Todo", { fg = p.bg, bg = p.yellow, bold = true })
hl("Error", { fg = p.bright_red })

hl("@variable", { fg = p.fg })
hl("@variable.builtin", { fg = p.bright_red })
hl("@variable.parameter", { fg = p.lavender })
hl("@constructor", { fg = p.yellow })
hl("@string.escape", { fg = p.cyan })
hl("@punctuation.bracket", { fg = p.lavender })
hl("@punctuation.delimiter", { fg = p.lavender })

----------------------------------------------------------------------
-- 5. DIAGNOSTICS, LSP, GIT DIFF
----------------------------------------------------------------------
local diag = {
    Error = p.bright_red,
    Warn  = p.yellow,
    Info  = p.cyan,
    Hint  = p.green,
    Ok    = p.bright_green,
}
for name, color in pairs(diag) do
    hl("Diagnostic" .. name, { fg = color })
    hl("DiagnosticVirtualText" .. name, { fg = color, bg = mix(p.bg, color, 0.08) })
    hl("DiagnosticUnderline" .. name, { sp = color, undercurl = true })
end

hl("LspReferenceText", { bg = sel })
hl("LspReferenceRead", { bg = sel })
hl("LspReferenceWrite", { bg = sel, underline = true })
hl("LspInlayHint", { fg = p.grey, bg = alt })

hl("DiffAdd", { bg = mix(p.bg, p.green, 0.15) })
hl("DiffChange", { bg = mix(p.bg, p.blue, 0.18) })
hl("DiffDelete", { fg = p.red, bg = mix(p.bg, p.red, 0.15) })
hl("DiffText", { bg = mix(p.bg, p.cyan, 0.30) })
hl("Added", { fg = p.green })
hl("Changed", { fg = p.blue })
hl("Removed", { fg = p.red })

hl("SpellBad", { sp = p.red, undercurl = true })
hl("SpellCap", { sp = p.yellow, undercurl = true })

----------------------------------------------------------------------
-- 6. PLUGINS
----------------------------------------------------------------------
hl("TelescopeNormal", { link = "NormalFloat" })
hl("TelescopeBorder", { link = "FloatBorder" })
hl("TelescopeMatching", { fg = p.yellow, bold = true })
hl("TelescopePromptPrefix", { fg = p.green })
hl("CmpItemAbbrMatch", { fg = p.blue, bold = true })
hl("CmpItemAbbrMatchFuzzy", { fg = p.blue, bold = true })
hl("CmpItemAbbrDeprecated", { fg = p.grey, strikethrough = true })
hl("CmpItemMenu", { fg = p.grey })

----------------------------------------------------------------------
-- 7. :terminal colors
----------------------------------------------------------------------
local term = {
    "#10111a", p.red, p.green, p.yellow, p.blue, p.purple, p.cyan, "#a9b1d6",
    "#414868", p.bright_red, "#5ce6a3", "#ffc847", "#5c94eb", "#bb9af7", p.light_blue, p.fg,
}
for i, color in ipairs(term) do vim.g["terminal_color_" .. (i - 1)] = color end
