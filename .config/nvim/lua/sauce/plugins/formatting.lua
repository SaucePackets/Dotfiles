local conform = require("conform")

local oxfmtFormatter = { "oxfmt", "prettierd", "prettier", stop_after_first = true }

conform.setup({
	default_format_opts = {
		timeout_ms = 3000,
		async = false,
		quiet = false,
		lsp_format = "fallback",
	},
	formatters_by_ft = {
		javascript = oxfmtFormatter,
		typescript = oxfmtFormatter,
		javascriptreact = oxfmtFormatter,
		typescriptreact = oxfmtFormatter,
		json = oxfmtFormatter,
		css = oxfmtFormatter,
		html = oxfmtFormatter,
		markdown = oxfmtFormatter,
		yaml = oxfmtFormatter,
		less = oxfmtFormatter,
		scss = oxfmtFormatter,
		graphql = oxfmtFormatter,
		liquid = oxfmtFormatter,
		["markdown.mdx"] = oxfmtFormatter,
		lua = { "stylua" },
		python = { "ruff_organize_imports", "ruff_format" },
		sh = { "shfmt" },
	},
	formatters = {
		oxfmt = {
			-- Only use oxfmt when the project has an oxfmt config
			-- (.oxfmtrc.json / .oxfmtrc.jsonc); otherwise fall back to prettier.
			require_cwd = true,
		},
	},
	-- :ToggleFormatter turns this off per buffer
	format_on_save = function(bufnr)
		if vim.b[bufnr].disable_autoformat then
			return
		end
		return {
			timeout_ms = 500,
			lsp_format = "fallback",
		}
	end,
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
	conform.format({ timeout_ms = 1000 })
end, { desc = "Format file or range (in visual mode)" })
