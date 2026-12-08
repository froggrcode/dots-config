-- lua/plugins/ui.lua
-- Status line + file icons. Icons need a Nerd Font in the terminal
-- (kitty/st already use one).

require("nvim-web-devicons").setup()

require("lualine").setup({
  options = {
    theme = "auto",              -- follows your colorscheme
    icons_enabled = true,
    section_separators = "",     -- flat look, fewer glyphs to render
    component_separators = "|",
  },
})
