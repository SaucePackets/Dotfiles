local augroup = vim.api.nvim_create_augroup("SauceConfig", { clear = true })

-- Turn off paste mode when leaving insert
vim.api.nvim_create_autocmd("InsertLeave", {
	group = augroup,
	pattern = "*",
	command = "set nopaste",
})

-- Disable the concealing in some file formats
vim.api.nvim_create_autocmd("FileType", {
	group = augroup,
	pattern = { "json", "jsonc" },
	callback = function()
		vim.opt_local.conceallevel = 0
	end,
})

-- Highlight the current line on only the active window
vim.api.nvim_create_autocmd({ "VimEnter", "WinEnter", "BufWinEnter" }, {
	group = augroup,
	command = "setlocal cursorline",
})
vim.api.nvim_create_autocmd("WinLeave", {
	group = augroup,
	command = "setlocal nocursorline",
})

-- Custom filetypes
vim.filetype.add({
	extension = {
		mjml = "html",
	},
})
