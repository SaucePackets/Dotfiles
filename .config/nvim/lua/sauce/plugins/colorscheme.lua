require("catppuccin").setup({
	integrations = {
		blink_cmp = true,
		gitsigns = true,
		mini = { enabled = true },
		snacks = { enabled = true },
		which_key = true,
	},
})
vim.cmd.colorscheme("catppuccin")
