-- lua/plugins/telescope.lua
-- Telescope = a fuzzy finder popup. Type a few letters, results narrow live,
-- <CR> opens, <C-n>/<C-p> (or arrows) move, <Esc> closes.
-- Needs ripgrep (for grep) and fd (for files): both are in home.nix.

local telescope = require("telescope")
local builtin = require("telescope.builtin")

telescope.setup({
  defaults = {
    -- never list these folders when searching for files
    file_ignore_patterns = { "^%.git/", "node_modules/", "^result/" },
  },
})

-- Faster sorting through the native fzf extension (installed in home.nix).
-- pcall = "try, and don't crash if it is missing".
pcall(telescope.load_extension, "fzf")

local function map(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { desc = desc })
end

map("<leader>ff", builtin.find_files, "Find file by name")
map("<leader>fg", builtin.live_grep,  "Search text in all files")
map("<leader>fb", builtin.buffers,    "Open buffers")
map("<leader>fr", builtin.oldfiles,   "Recent files")
map("<leader>fh", builtin.help_tags,  "Search nvim help")
map("<leader>fk", builtin.keymaps,    "Search keymaps (forgot one? look here)")
map("<leader>fd", builtin.diagnostics,"List errors/warnings")  -- (gl shows the one under the cursor)
