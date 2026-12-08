-- lua/plugins/harpoon.lua
-- Harpoon = a tiny pinned-files list. Pin the 3-4 files you are working on,
-- then jump between them instantly instead of searching every time.

local harpoon = require("harpoon")
harpoon:setup()

local function map(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { desc = desc })
end

map("<leader>a", function() harpoon:list():add() end, "Harpoon: pin this file")
map("<C-e>",     function() harpoon.ui:toggle_quick_menu(harpoon:list()) end,
    "Harpoon: show pinned files")

-- <leader>1..4 jump straight to pinned file number 1..4
for i = 1, 4 do
  map("<leader>" .. i, function() harpoon:list():select(i) end,
      "Harpoon: jump to file " .. i)
end
