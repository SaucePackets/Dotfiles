---@module 'blink.cmp'
---@type blink.cmp.Config
require("blink.cmp").setup({
	keymap = {
		preset = "enter",
		["<C-y>"] = { "select_and_accept" },
		["<C-j>"] = { "select_next", "fallback" },
		["<C-k>"] = { "select_prev", "fallback" },
		["<Tab>"] = false,
		["<S-Tab>"] = { "snippet_backward", "fallback" },
	},
	-- friendly-snippets + ~/.config/nvim/snippets (our JS/TS snippets)
	snippets = {
		preset = "default",
	},
	appearance = {
		nerd_font_variant = "mono",
		kind_icons = Sauce.icons.kinds,
	},
	completion = {
		accept = {
			auto_brackets = {
				enabled = true,
			},
		},
		menu = {
			draw = {
				treesitter = { "lsp" },
				columns = {
					{ "kind_icon" },
					{ "label", "label_description", gap = 1 },
					{ "kind" },
					{ "source_name" },
				},
			},
		},
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 200,
		},
		ghost_text = {
			enabled = true,
		},
		list = {
			selection = {
				preselect = false,
				auto_insert = false,
			},
		},
	},
	signature = {
		enabled = true,
	},
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
		providers = {
			path = { score_offset = 3 },
			snippets = { score_offset = 4 },
			buffer = { score_offset = -3 },
		},
	},
	fuzzy = {
		implementation = "prefer_rust_with_warning",
	},
	cmdline = {
		enabled = true,
		keymap = {
			preset = "cmdline",
			["<Right>"] = false,
			["<Left>"] = false,
		},
		completion = {
			list = { selection = { preselect = false } },
			menu = {
				auto_show = function()
					return vim.fn.getcmdtype() == ":"
				end,
			},
			ghost_text = { enabled = true },
		},
	},
})
