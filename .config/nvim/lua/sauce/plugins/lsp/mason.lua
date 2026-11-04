require("mason").setup({
	ui = {
		icons = {
			package_installed = "✓",
			package_pending = "➜",
			package_uninstalled = "✗",
		},
	},
})

require("mason-tool-installer").setup({
	ensure_installed = {
		-- LSP
		"lua-language-server",
		"vtsls",
		"eslint-lsp",
		"oxlint",
		"css-lsp",
		"tailwindcss-language-server",
		"rust-analyzer",
		"basedpyright",
		-- Formatters
		"oxfmt",
		"prettier",
		"prettierd",
		"stylua",
		"shfmt",
		"ruff",
	},
	auto_update = false,
	run_on_start = true,
})
