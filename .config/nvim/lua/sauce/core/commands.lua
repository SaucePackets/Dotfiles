vim.api.nvim_create_user_command("ToggleFormatter", function()
	require("sauce.utils.editor").toggle_formatter()
end, { desc = "Toggle format-on-save for current buffer" })
