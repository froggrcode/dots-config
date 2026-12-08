vim.opt.termguicolors = true
require("nvim-highlight-colors").setup({
  render = "background",
})
if vim.lsp.document_color then vim.lsp.document_color.enable(false) end

require("config.options")
require("config.keybinds")
require("plugins.lsp")
require("plugins.telescope")
require("plugins.harpoon")
require("plugins.treesitter")
require("plugins.ui")
require("plugins.cmp")
require("plugins.colors")
