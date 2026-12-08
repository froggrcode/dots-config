-- colors/vesper-berserk.lua
-- Customized Vesper-Berserk hybrid colorscheme for Neovim.
-- Maps Vesper's near-black minimal styling with the crimson and cyan tones of the artwork.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "vesper-berserk"

----------------------------------------------------------------------
-- 1. PALETTE (shared file link with custom fallback)
----------------------------------------------------------------------
local ok, p = pcall(dofile, vim.fn.expand("~/.config/oxwm/vesper_berserk.lua"))
if not ok or type(p) ~= "table" then
    p = {
        -- Vesper Canvas Bases
        bg = "#101010",
        fg = "#E4E4E4",
        grey = "#505050",

        -- Berserk Art Extractions
        red = "#C8231E",      -- Zodd's deep crimson
        bright_red = "#FF3B30", -- Intense laser eye red
        green = "#4B7E80",    -- Atmospheric cyan-teal
        bright_green = "#7AC2C5", -- Lighter teal cloud accent
        cyan = "#5FA5A8",     -- Blinding core light cyan
        light_blue = "#8FE4E8", -- Pure bright highlight
        blue = "#3C6366",     -- Deep fog shadows
        lavender = "#4C7E82", -- Muted blue-teal
        purple = "#A64F4B",   -- Warm blood-rust undertone
        yellow = "#9E8462",   -- Skull Knight cape/parchment tone
        orange = "#C56561",   -- Rust/copper accent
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

-- Balanced Vesper derivations
local alt    = mix(p.bg, p.fg, 0.03)   -- crisp container surfaces
local sel    = mix(p.bg, p.cyan, 0.16) -- smoky cyan-tinted selection
local border = "#262626"               -- solid uniform UI frame
local dim    = mix(p.bg, p.fg, 0.20)   -- subtle guides

local function hl(group, spec) vim.api.nvim_set_hl(0, group, spec) end

----------------------------------------------------------------------
-- 3. EDITOR UI
----------------------------------------------------------------------
hl("Normal", { fg = p.fg, bg = p.bg })
hl("NormalNC", { link = "Normal" })
hl("NormalFloat", { fg = p.fg, bg = alt })
hl("FloatBorder", { fg = border, bg = alt })
hl("FloatTitle", { fg = p.cyan, bg = alt, bold = true })
hl("CursorLine", { bg = alt })
hl("CursorLineNr", { fg = p.bright_green, bold = true })
hl("LineNr", { fg = p.grey })
hl("SignColumn", { fg = p.grey, bg = p.bg })
hl("ColorColumn", { bg = alt })
hl("Visual", { bg = sel })
hl("VisualNOS", { bg = sel })
hl("Search", { fg = p.fg, bg = mix(p.bg, p.red, 0.35) })
hl("CurSearch", { fg = p.bg, bg = p.bright_red, bold = true })
hl("IncSearch", { fg = p.bg, bg = p.bright_red, bold = true })
hl("MatchParen", { fg = p.cyan, bold = true, underline = true })
hl("Folded", { fg = p.grey, bg = alt })
hl("FoldColumn", { fg = p.grey })
hl("WinSeparator", { fg = border })
hl("VertSplit", { link = "WinSeparator" })
hl("StatusLine", { fg = p.fg, bg = alt })
hl("StatusLineNC", { fg = p.grey, bg = alt })
hl("TabLine", { fg = p.grey, bg = alt })
hl("TabLineSel", { fg = p.fg, bg = p.bg, bold = true })
hl("TabLineFill", { bg = alt })
hl("Pmenu", { fg = p.fg, bg = alt })
hl("PmenuSel", { bg = sel, bold = true })
hl("PmenuSbar", { bg = alt })
hl("PmenuThumb", { bg = p.grey })
hl("MsgArea", { fg = p.fg })
hl("ModeMsg", { fg = p.cyan })
hl("MoreMsg", { fg = p.green })
hl("Question", { fg = p.green })
hl("ErrorMsg", { fg = p.bright_red })
hl("WarningMsg", { fg = p.orange })
hl("Title", { fg = p.cyan, bold = true })
hl("Directory", { fg = p.cyan })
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
hl("Character", { fg = p.green })
hl("Number", { fg = p.yellow })
hl("Boolean", { fg = p.orange })
hl("Float", { link = "Number" })
hl("Identifier", { fg = p.fg })
hl("Function", { fg = p.cyan })
hl("Statement", { fg = p.red })
hl("Operator", { fg = p.fg })
hl("Keyword", { fg = p.red })
hl("PreProc", { fg = p.purple })
hl("Type", { fg = p.bright_green })
hl("Special", { fg = p.light_blue })
hl("Delimiter", { fg = p.lavender })
hl("Underlined", { fg = p.light_blue, underline = true })
hl("Todo", { fg = p.bg, bg = p.cyan, bold = true })
hl("Error", { fg = p.bright_red })

hl("@variable", { fg = p.fg })
hl("@variable.builtin", { fg = p.bright_red })
hl("@variable.parameter", { fg = p.lavender })
hl("@constructor", { fg = p.bright_green })
hl("@string.escape", { fg = p.light_blue })
hl("@punctuation.bracket", { fg = p.lavender })
hl("@punctuation.delimiter", { fg = p.lavender })

----------------------------------------------------------------------
-- 5. DIAGNOSTICS, LSP, GIT DIFF
----------------------------------------------------------------------
local diag = {
    Error = p.bright_red,
    Warn = p.orange,
    Info = p.light_blue,
    Hint = p.green,
    Ok = p.bright_green,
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
hl("DiffChange", { bg = mix(p.bg, p.blue, 0.15) })
hl("DiffDelete", { fg = p.red, bg = mix(p.bg, p.red, 0.15) })
hl("DiffText", { bg = mix(p.bg, p.cyan, 0.30) })
hl("Added", { fg = p.green })
hl("Changed", { fg = p.cyan })
hl("Removed", { fg = p.red })

hl("SpellBad", { sp = p.red, undercurl = true })
hl("SpellCap", { sp = p.yellow, undercurl = true })

----------------------------------------------------------------------
-- 6. PLUGINS
----------------------------------------------------------------------
hl("TelescopeNormal", { link = "NormalFloat" })
hl("TelescopeBorder", { link = "FloatBorder" })
hl("TelescopeMatching", { fg = p.bright_green, bold = true })
hl("TelescopePromptPrefix", { fg = p.cyan })
hl("CmpItemAbbrMatch", { fg = p.cyan, bold = true })
hl("CmpItemAbbrMatchFuzzy", { fg = p.cyan, bold = true })
hl("CmpItemAbbrDeprecated", { fg = p.grey, strikethrough = true })
hl("CmpItemMenu", { fg = p.grey })

----------------------------------------------------------------------
-- 7. :terminal colors
----------------------------------------------------------------------
local term = {
    p.bg, p.red, p.green, p.yellow, p.blue, p.purple, p.cyan, p.fg,
    p.grey, p.bright_red, p.bright_green, p.orange, p.lavender, p.purple, p.light_blue, p.fg,
}
for i, color in ipairs(term) do vim.g["terminal_color_" .. (i - 1)] = color end
