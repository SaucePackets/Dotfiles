local lazygit = require("sauce.utils.lazygit")

require("snacks").setup({
	bigfile = { enabled = true },
	dashboard = { enabled = false }, -- keep Neovim's built-in intro screen
	indent = { enabled = true },
	input = { enabled = true },
	notifier = {
		enabled = true,
		timeout = 3000,
	},
	picker = {
		enabled = true,
		sources = {
			files = { hidden = true },
			grep = { hidden = true },
		},
	},
	quickfile = { enabled = true },
	scope = { enabled = true },
	scroll = {
		enabled = true,
		animate = {
			duration = { step = 15, total = 150 },
			easing = "linear",
		},
		spamming = 10, -- threshold for spamming detection
	},
	statuscolumn = { enabled = true },
	words = { enabled = true },
	lazygit = {
		enabled = true,
		configure = true, -- auto-sets nvim-remote preset & syncs theme
		config = {
			-- Open files selected in lazygit in the pane it was launched from,
			-- instead of the nvim-remote preset's new tab. See utils/lazygit.lua.
			os = {
				edit = lazygit.edit_command(),
				editAtLine = lazygit.edit_command({ at_line = true }),
			},
		},
		theme = {
			activeBorderColor = { fg = "WarningMsg", bold = true },
		},
	},
})

local function map(keys)
	for _, k in ipairs(keys) do
		vim.keymap.set(k.mode or "n", k[1], k[2], { desc = k.desc, nowait = k.nowait, silent = true })
	end
end

--- Buffers picker that jumps to a window already showing the buffer (any tab)
local function buffers_reuse_win()
	Snacks.picker.buffers({
		confirm = function(picker, item)
			picker:close()
			if not item then
				return
			end
			vim.schedule(function()
				for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
					for _, win in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
						if vim.api.nvim_win_get_buf(win) == item.buf then
							vim.api.nvim_set_current_tabpage(tab)
							vim.api.nvim_set_current_win(win)
							return
						end
					end
				end
				vim.api.nvim_set_current_buf(item.buf)
			end)
		end,
	})
end

map({
	-- craftzdog-style quick pickers
	{ ";f", function() Snacks.picker.files() end, desc = "Find files" },
	{ ";r", function() Snacks.picker.grep() end, desc = "Live grep" },
	{ ";;", function() Snacks.picker.resume() end, desc = "Resume picker" },
	{ "\\\\", buffers_reuse_win, desc = "List buffers" },
	{ ";e", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
	{ ";c", function() Snacks.picker.lsp_incoming_calls() end, desc = "LSP incoming calls" },
	{ ";n", function() Snacks.picker.notifications() end, desc = "Notifications" },
	{ ";g", lazygit.open, desc = "Lazygit" },
	{ ";h", function() Snacks.picker.git_diff() end, desc = "Git diff (hunks)" },

	-- Top pickers
	{ "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
	{ "<leader>,", buffers_reuse_win, desc = "Buffers" },
	{ "<leader>/", function() Snacks.picker.grep() end, desc = "Grep" },
	{ "<leader>:", function() Snacks.picker.command_history() end, desc = "Command History" },
	{ "<leader>n", function() Snacks.picker.notifications() end, desc = "Notification History" },

	-- Find
	{ "<leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
	{ "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent Files" },
	{ "<leader>fs", function() Snacks.picker.grep() end, desc = "Find String (Grep)" },
	{ "<leader>fc", function() Snacks.picker.grep_word() end, desc = "Find String Under Cursor", mode = { "n", "x" } },
	{ "<leader>fb", buffers_reuse_win, desc = "Find Buffers" },
	{ "<leader>fh", function() Snacks.picker.help() end, desc = "Find Help" },
	{ "<leader>ft", function() Snacks.picker.todo_comments() end, desc = "Find Todos" },
	{ "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Find Keymaps" },
	{ "<leader>fg", function() Snacks.picker.git_files() end, desc = "Find Git Files" },
	{ "<leader>fC", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find Config File" },

	-- Git (pickers; blame/stage live in gitsigns.lua)
	{ "<leader>gg", lazygit.open, desc = "Lazygit" },
	{ "<leader>gc", function() Snacks.picker.git_branches() end, desc = "Git Branches (checkout)" },
	{ "<leader>gt", function() Snacks.picker.git_status() end, desc = "Git Status" },
	{ "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git Log" },
	{ "<leader>gL", function() Snacks.picker.git_log_line() end, desc = "Git Log Line" },
	{ "<leader>gf", function() Snacks.picker.git_log_file() end, desc = "Git Log File" },
	{ "<leader>gS", function() Snacks.picker.git_stash() end, desc = "Git Stash" },
	{ "<leader>gi", function() Snacks.picker.gh_issue() end, desc = "GitHub Issues (open)" },
	{ "<leader>gI", function() Snacks.picker.gh_issue({ state = "all" }) end, desc = "GitHub Issues (all)" },
	{ "<leader>gp", function() Snacks.picker.gh_pr() end, desc = "GitHub Pull Requests (open)" },
	{ "<leader>gP", function() Snacks.picker.gh_pr({ state = "all" }) end, desc = "GitHub Pull Requests (all)" },

	-- Search
	{ "<leader>sb", function() Snacks.picker.lines() end, desc = "Buffer Lines" },
	{ "<leader>sB", function() Snacks.picker.grep_buffers() end, desc = "Grep Open Buffers" },
	{ "<leader>sg", function() Snacks.picker.grep() end, desc = "Grep" },
	{ "<leader>sw", function() Snacks.picker.grep_word() end, desc = "Visual selection or word", mode = { "n", "x" } },
	{ '<leader>s"', function() Snacks.picker.registers() end, desc = "Registers" },
	{ "<leader>s/", function() Snacks.picker.search_history() end, desc = "Search History" },
	{ "<leader>sa", function() Snacks.picker.autocmds() end, desc = "Autocmds" },
	{ "<leader>sc", function() Snacks.picker.command_history() end, desc = "Command History" },
	{ "<leader>sC", function() Snacks.picker.commands() end, desc = "Commands" },
	{ "<leader>sd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
	{ "<leader>sD", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },
	{ "<leader>sh", function() Snacks.picker.help() end, desc = "Help Pages" },
	{ "<leader>sH", function() Snacks.picker.highlights() end, desc = "Highlights" },
	{ "<leader>si", function() Snacks.picker.icons() end, desc = "Icons" },
	{ "<leader>sj", function() Snacks.picker.jumps() end, desc = "Jumps" },
	{ "<leader>sk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
	{ "<leader>sl", function() Snacks.picker.loclist() end, desc = "Location List" },
	{ "<leader>sm", function() Snacks.picker.marks() end, desc = "Marks" },
	{ "<leader>sM", function() Snacks.picker.man() end, desc = "Man Pages" },
	{ "<leader>sq", function() Snacks.picker.qflist() end, desc = "Quickfix List" },
	{ "<leader>sR", function() Snacks.picker.resume() end, desc = "Resume" },
	{ "<leader>su", function() Snacks.picker.undo() end, desc = "Undo History" },
	{ "<leader>ss", function() Snacks.picker.lsp_symbols() end, desc = "LSP Symbols" },
	{ "<leader>sS", function() Snacks.picker.lsp_workspace_symbols() end, desc = "LSP Workspace Symbols" },
	{ "<leader>uC", function() Snacks.picker.colorschemes() end, desc = "Colorschemes" },

	-- LSP
	{ "gd", function() Snacks.picker.lsp_definitions({ jump = { reuse_win = false } }) end, desc = "Goto Definition" },
	{ "gD", function() Snacks.picker.lsp_declarations() end, desc = "Goto Declaration" },
	{ "gr", function() Snacks.picker.lsp_references() end, nowait = true, desc = "References" },
	{ "gy", function() Snacks.picker.lsp_type_definitions() end, desc = "Goto T[y]pe Definition" },
	{ "gai", function() Snacks.picker.lsp_incoming_calls() end, desc = "C[a]lls Incoming" },
	{ "gao", function() Snacks.picker.lsp_outgoing_calls() end, desc = "C[a]lls Outgoing" },
	{ "<leader>cl", function() Snacks.picker.lsp_config() end, desc = "LSP Info" },
	{ "<leader>cR", function() Snacks.rename.rename_file() end, desc = "Rename File" },

	-- Other
	{ "<leader>z", function() Snacks.zen() end, desc = "Toggle Zen Mode" },
	{ "<leader>Z", function() Snacks.zen.zoom() end, desc = "Toggle Zoom" },
	{ "<leader>.", function() Snacks.scratch() end, desc = "Toggle Scratch Buffer" },
	{ "<leader>S", function() Snacks.scratch.select() end, desc = "Select Scratch Buffer" },
	{ "<leader>bd", function() Snacks.bufdelete() end, desc = "Delete Buffer" },
	{ "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss All Notifications" },
	{ "<c-/>", function() Snacks.terminal() end, desc = "Toggle Terminal", mode = { "n", "t" } },
	{ "<c-_>", function() Snacks.terminal() end, desc = "which_key_ignore", mode = { "n", "t" } },
	{ "]]", function() Snacks.words.jump(vim.v.count1) end, desc = "Next Reference", mode = { "n", "t" } },
	{ "[[", function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev Reference", mode = { "n", "t" } },
	{
		"<leader>N",
		function()
			Snacks.win({
				file = vim.api.nvim_get_runtime_file("doc/news.txt", false)[1],
				width = 0.6,
				height = 0.6,
				wo = { spell = false, wrap = false, signcolumn = "yes", statuscolumn = " ", conceallevel = 3 },
			})
		end,
		desc = "Neovim News",
	},
})

-- Debug globals
_G.dd = function(...)
	Snacks.debug.inspect(...)
end
_G.bt = function()
	Snacks.debug.backtrace()
end
vim._print = function(_, ...)
	dd(...)
end

-- Toggle mappings
Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
Snacks.toggle.diagnostics():map("<leader>ud")
Snacks.toggle.line_number():map("<leader>ul")
Snacks.toggle
	.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 })
	:map("<leader>uc")
Snacks.toggle.treesitter():map("<leader>uT")
Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>ub")
Snacks.toggle.inlay_hints():map("<leader>uh")
Snacks.toggle.indent():map("<leader>ug")
Snacks.toggle.dim():map("<leader>uD")
