local gh = function(x)
	return "https://github.com/" .. x
end

-- Run build steps after install/update. Registered before vim.pack.add so the
-- first install triggers it too.
vim.api.nvim_create_autocmd("PackChanged", {
	group = vim.api.nvim_create_augroup("SaucePackHooks", { clear = true }),
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	-- UI
	{ src = gh("catppuccin/nvim"), name = "catppuccin" },
	{ src = gh("nvim-mini/mini.icons") },
	{ src = gh("folke/snacks.nvim") },
	{ src = gh("folke/which-key.nvim") },
	{ src = gh("folke/trouble.nvim") },
	{ src = gh("nvim-lualine/lualine.nvim") },
	{ src = gh("b0o/incline.nvim") },
	{ src = gh("esmuellert/codediff.nvim") },
	{ src = gh("rachartier/tiny-cmdline.nvim") },
	-- Editor
	{ src = gh("stevearc/conform.nvim") },
	{ src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
	{ src = gh("windwp/nvim-ts-autotag") },
	{ src = gh("nvim-mini/mini.pairs") },
	{ src = gh("nvim-mini/mini.surround") },
	{ src = gh("nvim-mini/mini.ai") },
	{ src = gh("craftzdog/mini.diff"), version = "feat/grouping" },
	{ src = gh("saghen/blink.cmp"), version = vim.version.range("^1") },
	{ src = gh("rafamadriz/friendly-snippets") },
	{ src = gh("folke/todo-comments.nvim") },
	{ src = gh("lewis6991/gitsigns.nvim") },
	{ src = gh("linrongbin16/gitlinker.nvim") },
	{ src = gh("brenoprata10/nvim-highlight-colors") },
	{ src = gh("nvim-lua/plenary.nvim") },
	{ src = gh("ThePrimeagen/harpoon"), version = "harpoon2" },
	{ src = gh("christoomey/vim-tmux-navigator") },
	{ src = gh("tpope/vim-dadbod") },
	{ src = gh("tpope/vim-dotenv") },
	-- LSP
	{ src = gh("neovim/nvim-lspconfig") },
	{ src = gh("mason-org/mason.nvim") },
	{ src = gh("WhoIsSethDaniel/mason-tool-installer.nvim") },
	-- Util
	{ src = gh("stevearc/oil.nvim") },
})

-- UI
require("sauce.plugins.colorscheme")
require("sauce.plugins.icons")
require("sauce.plugins.snacks")
require("sauce.plugins.whichkey")
require("sauce.plugins.trouble")
require("sauce.plugins.lualine")
require("sauce.plugins.tabline")
require("sauce.plugins.incline")
require("sauce.plugins.tiny-cmdline")
require("sauce.plugins.codediff")
-- Editor
require("sauce.plugins.treesitter")
require("sauce.plugins.blink")
require("sauce.plugins.mini")
require("sauce.plugins.todo-comments")
require("sauce.plugins.gitsigns")
require("sauce.plugins.gitlinker")
require("sauce.plugins.formatting")
require("sauce.plugins.highlight-colors")
require("sauce.plugins.harpoon")
require("sauce.plugins.tmux-navigator")
-- LSP
require("sauce.plugins.lsp.mason")
require("sauce.plugins.lsp.lsp")
-- Util
require("sauce.plugins.oil")
