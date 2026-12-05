local oil = require("oil")

--- Prompt for a name and create it in the directory oil is showing, like the
--- old telescope file_browser `N`. A trailing "/" makes a directory, and
--- nested paths ("a/b/c.lua") create their parent directories.
local function create_entry()
	local dir = oil.get_current_dir()
	if not dir then
		return
	end
	vim.ui.input({ prompt = "New file (end with / for a directory): " }, function(name)
		if not name or vim.trim(name) == "" then
			return
		end
		name = vim.trim(name)
		local path = vim.fs.joinpath(dir, name)
		if vim.uv.fs_stat(path) then
			vim.notify(name .. " already exists", vim.log.levels.WARN)
			return
		end
		if name:sub(-1) == "/" then
			vim.fn.mkdir(path, "p")
		else
			vim.fn.mkdir(vim.fs.dirname(path), "p")
			local fd = assert(vim.uv.fs_open(path, "w", 420))
			vim.uv.fs_close(fd)
		end
		require("oil.actions").refresh.callback()
	end)
end

-- File explorer (replaces neo-tree and netrw)
oil.setup({
	columns = {
		"icon",
		{ "permissions", highlight = "Type" },
		{ "size", highlight = "String" },
		{ "mtime", highlight = "Keyword" },
	},
	keymaps = {
		-- Same keys as the old telescope file_browser
		["N"] = { callback = create_entry, desc = "New file/directory", mode = "n" },
		["h"] = { "actions.parent", mode = "n" },
		["l"] = { "actions.select", mode = "n" },
		["q"] = { "actions.close", mode = "n" },
		["<Esc>"] = { "actions.close", mode = "n" },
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
