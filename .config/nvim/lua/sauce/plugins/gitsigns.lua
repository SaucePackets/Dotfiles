local gs = require("gitsigns")

gs.setup()

local function map(mode, l, r, desc)
	vim.keymap.set(mode, l, r, { desc = desc })
end

-- Navigation
map("n", "]h", function()
	gs.nav_hunk("next")
end, "Next hunk")
map("n", "[h", function()
	gs.nav_hunk("prev")
end, "Previous hunk")

-- Blame
map("n", "<leader>gb", gs.blame_line, "Blame current line")
map("n", "<leader>gB", gs.blame, "Blame buffer")

-- Open the file as of the commit that last touched this line, in a new tab
map("n", "<leader>go", function()
	local async = require("gitsigns.async")
	local cache = require("gitsigns.cache").cache

	async.run(function()
		local bufnr = vim.api.nvim_get_current_buf()
		local lnum = vim.api.nvim_win_get_cursor(0)[1]
		local bcache = cache[bufnr]
		if not bcache then
			return
		end

		bcache:get_blame(lnum)
		local blame = bcache.blame
		if not blame or not blame.entries or not blame.entries[lnum] then
			return
		end

		local info = blame.entries[lnum]
		local sha = info.commit.sha

		-- Check if uncommitted (sha is all zeros)
		if tonumber("0x" .. sha:sub(1, 8)) == 0 then
			vim.notify("Line not committed yet", vim.log.levels.WARN)
			return
		end

		vim.cmd.tabnew()
		require("gitsigns.actions.diffthis").show(bufnr, sha, info.filename)
		async.schedule()
		pcall(vim.api.nvim_win_set_cursor, 0, { info.orig_lnum or lnum, 0 })
	end)
end, "Open file from blamed commit")

-- Staging
map("n", "<leader>gs", function()
	if #(gs.get_hunks() or {}) > 0 then
		gs.stage_buffer()
	else
		gs.reset_buffer_index()
	end
end, "Toggle stage buffer")
map("n", "<leader>gh", gs.stage_hunk, "Toggle stage hunk")
map("v", "<leader>gh", function()
	gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
end, "Toggle stage hunk")
map("n", "<leader>gR", gs.reset_hunk, "Reset hunk")
map("v", "<leader>gR", function()
	gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
end, "Reset hunk")

-- Text object
map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "Select hunk")
