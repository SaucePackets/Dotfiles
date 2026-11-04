local harpoon = require("harpoon")
harpoon:setup({})

local keymap = vim.keymap

keymap.set("n", "<leader>hm", function() harpoon:list():add() end, { desc = "Mark file with harpoon" })
keymap.set("n", "<leader>hr", function() harpoon:list():remove() end, { desc = "Remove file from harpoon" })
keymap.set("n", "<leader>hn", function() harpoon:list():next() end, { desc = "Go to next harpoon mark" })
keymap.set("n", "<leader>hp", function() harpoon:list():prev() end, { desc = "Go to previous harpoon mark" })

-- Toggle harpoon menu
keymap.set("n", "<leader>hv", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "Harpoon Menu" })

-- Quick navigation to harpooned files (1-5)
for i = 1, 5 do
	keymap.set("n", "<leader>" .. i, function() harpoon:list():select(i) end, { desc = "Harpoon File " .. i })
end
