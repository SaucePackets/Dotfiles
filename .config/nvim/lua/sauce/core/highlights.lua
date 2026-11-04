local opt = vim.opt -- for conciseness

opt.winblend = 0
opt.wildoptions = "pum"
opt.background = "dark"

-- highlight yanked text using the "Visual" highlight group
vim.api.nvim_create_autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
	callback = function()
		vim.hl.on_yank({ higroup = "Visual", timeout = 100 })
	end,
})
