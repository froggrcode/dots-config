-- lua/plugins/treesitter.lua
-- Treesitter = syntax highlighting that actually understands the code
-- (instead of regex guessing). The grammars are installed by Nix
-- (withAllGrammars in home.nix), so there is nothing to download.
--
-- We use Neovim's built-in treesitter so this works whatever version of the
-- nvim-treesitter plugin is installed: start it for every file type that has
-- a grammar, and quietly do nothing for the ones that do not.

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("my.treesitter", { clear = true }),
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})

-- Handy for learning/debugging:
--   :Inspect      what highlight group is under the cursor
--   :InspectTree  the syntax tree of the current file
