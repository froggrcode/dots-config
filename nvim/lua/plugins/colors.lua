-- lua/plugins/colors.lua
-- Colorscheme picker + transparency + remembering your choice.
--
--   <leader>fc   pick a colorscheme (live preview as you move; <CR> keeps it)
--   <leader>tt   toggle transparency on/off
--
-- The theme plugins themselves are installed in home.nix
-- (kanagawa-nvim, catppuccin-nvim, gruvbox-nvim, everforest).

local DEFAULT = "kanagawa-hybrid"   -- your custom theme (colors/kanagawa-hybrid.lua); used before you pick anything
local state_file = vim.fn.stdpath("state") .. "/colorscheme.txt"

-- Transparency on by default; <leader>tt flips it.
vim.g.transparent = true

----------------------------------------------------------------------
-- Transparency
-- Themes paint a solid background. "Transparent" just means clearing the
-- background of the main groups so your terminal's own background shows
-- through. We keep each group's other settings (text color, etc.).
-- For a see-through look the TERMINAL must be see-through too:
-- kitty.conf -> background_opacity 0.9 (picom does the blur/compositing).
----------------------------------------------------------------------
local groups = {
  "Normal", "NormalNC", "NormalFloat", "FloatBorder", "SignColumn",
  "LineNr", "CursorLineNr", "EndOfBuffer", "MsgArea", "WinSeparator",
  "FoldColumn", "TelescopeNormal", "TelescopeBorder",
}

local function clear_backgrounds()
  for _, group in ipairs(groups) do
    local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
    if ok then
      hl.bg = "NONE"
      hl.ctermbg = "NONE"
      vim.api.nvim_set_hl(0, group, hl)
    end
  end
end

-- Runs after EVERY colorscheme change, because a new theme resets the
-- highlights. It also remembers your choice for the next start.
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("my.colors", { clear = true }),
  callback = function()
    if vim.g.transparent then clear_backgrounds() end
    if vim.g.colors_name then
      pcall(vim.fn.writefile, { vim.g.colors_name }, state_file)
    end
  end,
})

----------------------------------------------------------------------
-- Load the saved theme (or the default). pcall = "try, and don't crash
-- if the theme is missing", so a typo never breaks nvim at startup.
----------------------------------------------------------------------
local saved = vim.fn.filereadable(state_file) == 1 and vim.fn.readfile(state_file)[1]
if not pcall(vim.cmd.colorscheme, saved or DEFAULT) then
  pcall(vim.cmd.colorscheme, DEFAULT)
end

----------------------------------------------------------------------
-- Keys
----------------------------------------------------------------------
vim.keymap.set("n", "<leader>fc", function()
  require("telescope.builtin").colorscheme({ enable_preview = true })
end, { desc = "Pick colorscheme" })

vim.keymap.set("n", "<leader>tt", function()
  vim.g.transparent = not vim.g.transparent
  -- Re-apply the current theme: this restores the solid background when
  -- turning transparency off, and clears it again when turning it on.
  vim.cmd.colorscheme(vim.g.colors_name or DEFAULT)
end, { desc = "Toggle transparency" })
