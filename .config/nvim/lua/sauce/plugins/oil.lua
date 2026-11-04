local oil = require("oil")

-- File explorer (replaces neo-tree and netrw)
oil.setup({
	columns = {
		"icon",
		{ "permissions", highlight = "Type" },
		{ "size", highlight = "String" },
		{ "mtime", highlight = "Keyword" },
	},
	keymaps = {
		["h"] = { "actions.parent", mode = "n" },
		["q"] = { "actions.close", mode = "n" },
	},
	view_options = {
		show_hidden = true,
	},
	float = {
		border = "rounded",
		win_options = {
			winblend = 0,
		},
		max_width = 200,
	},
	preview_win = {
		update_on_cursor_moved = true,
	},
	lsp_file_methods = {
		enabled = true,
		timeout_ms = 1000,
		autosave_changes = true,
	},
})

local function float_with_preview(dir)
	return function()
		oil.open_float(dir, { preview = {} })
	end
end

local keymap = vim.keymap
keymap.set("n", "sf", float_with_preview(), { desc = "File explorer (float)" })
keymap.set("n", "<leader>sf", float_with_preview(), { desc = "File explorer (current dir)" })
keymap.set("n", "<leader>sF", float_with_preview(vim.fn.expand("~")), { desc = "File explorer (home)" })
keymap.set("n", "<leader>ee", float_with_preview(), { desc = "File explorer" })
keymap.set("n", "<leader>ec", float_with_preview(vim.fn.stdpath("config")), { desc = "File explorer (config)" })
