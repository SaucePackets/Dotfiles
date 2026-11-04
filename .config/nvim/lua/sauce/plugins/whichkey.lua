local wk = require("which-key")

wk.setup({
	preset = "modern",
	icons = {
		group = "", -- Remove the + icon before groups
	},
	spec = {
		{ "<leader>b", group = "Buffer" },
		{ "<leader>c", group = "Code" },
		{ "<leader>d", group = "Diff (CodeDiff)" },
		{ "<leader>e", group = "Explorer" },
		{ "<leader>f", group = "Find" },
		{ "<leader>g", group = "Git" },
		{ "<leader>h", group = "Harpoon" },
		{ "<leader>n", group = "Notifications" },
		{ "<leader>q", group = "Quit/Session" },
		{ "<leader>s", group = "Search" },
		{ "<leader>t", group = "Tab" },
		{ "<leader>u", group = "UI/Toggle" },
		{ "<leader>w", group = "Window" },
		{ "<leader>x", group = "Trouble/Diagnostics" },
		{ "<leader>y", group = "Yank path" },
		{ "[", group = "Prev" },
		{ "]", group = "Next" },
		{ "g", group = "Goto" },
		{ "gs", group = "Surround" },
	},
	delay = 200,
})

vim.keymap.set("n", "<leader>?", function()
	wk.show({ global = false })
end, { desc = "Buffer Local Keymaps (which-key)" })
