-- lua/plugins/cmp.lua
-- Completion popup. nvim-cmp collects suggestions from "sources" and shows
-- them as you type. (lsp.lua only loads cmp_nvim_lsp for its capabilities;
-- without this file there is no popup at all.)
--
--   <C-n> / <C-p>   next / previous suggestion
--   <CR>            accept the suggestion you selected (does nothing if you
--                   have not selected one, so Enter still makes a new line)
--   <C-Space>       open the popup manually
--   <C-e>           close the popup

local cmp = require("cmp")

cmp.setup({
  -- Some LSP suggestions are snippets; Neovim has a built-in expander.
  snippet = {
    expand = function(args) vim.snippet.expand(args.body) end,
  },

  mapping = cmp.mapping.preset.insert({
    ["<C-n>"]     = cmp.mapping.select_next_item(),
    ["<C-p>"]     = cmp.mapping.select_prev_item(),
    ["<CR>"]      = cmp.mapping.confirm({ select = false }),
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<C-e>"]     = cmp.mapping.abort(),
  }),

  -- Order matters: earlier sources rank higher.
  sources = cmp.config.sources({
    { name = "nvim_lsp" },  -- from the language server (lua, nix, c, ...)
    { name = "path" },      -- file paths: type ./ or ~/
  }, {
    { name = "buffer" },    -- words already in the open files
  }),
})
