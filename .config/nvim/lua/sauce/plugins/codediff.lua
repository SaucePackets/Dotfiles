require("codediff").setup({
	explorer = {
		width = 50,
		auto_open_on_cursor = true,
		view_mode = "tree", -- "list" or "tree"
		line_stats = {
			enabled = true,
		},
	},
	diff = {
		compact = true,
		compact_context_lines = 8,
		compact_sync_folds = true, -- open/close folds in both panes together
	},
	keymaps = {
		view = {},
	},
})

local keymap = vim.keymap
keymap.set("n", "<leader>dv", "<cmd>CodeDiff<cr>", { desc = "Toggle CodeDiff" })
keymap.set("n", "<leader>dh", "<cmd>CodeDiff history %<cr>", { desc = "File history (current file)" })
keymap.set("n", "<leader>dH", "<cmd>CodeDiff history<cr>", { desc = "File history (repo)" })
