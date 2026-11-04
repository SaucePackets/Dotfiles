local opt = vim.opt -- for conciseness

-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- General Settings
opt.number = true
opt.relativenumber = true
opt.title = true
opt.cursorline = true
opt.showcmd = true
opt.fillchars = { eob = " ", diff = "╱" }
opt.scrolloff = 10
opt.sidescrolloff = 8

opt.spelllang = "en_us"
opt.spell = true

-- Undercurl
vim.cmd([[let &t_Cs = "\e[4:3m"]])
vim.cmd([[let &t_Ce = "\e[4:0m"]])

-- Add asterisks in block comments
opt.formatoptions:append({ "r" })

-- Open new window
opt.splitbelow = true
opt.splitright = true

-- tabs & indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true

-- line wrapping
opt.wrap = false
opt.linebreak = true

-- search settings
opt.hlsearch = true
opt.ignorecase = true -- ignore case when searching
opt.smartcase = true -- if you include mixed case in your search, assumes you want case-sensitive

-- Visual settings
opt.termguicolors = true
opt.signcolumn = "yes" -- show sign column so that text doesn't shift
opt.showmatch = true
opt.matchtime = 2
opt.cmdheight = 0 -- floating cmdline via ui2 + tiny-cmdline
opt.laststatus = 3 -- global statusline
opt.completeopt = "menuone,noinsert,noselect"
opt.pumheight = 10
opt.pumblend = 10
opt.winborder = "rounded" -- default border for floating windows

-- File handling
opt.writebackup = false
opt.swapfile = false
opt.undofile = true
opt.undodir = vim.fn.expand("~/.cache/nvim/undodir")
opt.updatetime = 300
opt.timeoutlen = 500
opt.ttimeoutlen = 0

-- Behavior settings
opt.path:append("**")
opt.wildignore:append({ "*/node_modules/*", "*.o", "*.obj", "*.pyc", "*.class", "*.jar" })
opt.wildmode = "longest:full,full"
opt.clipboard:append("unnamedplus") -- use system clipboard as default register
opt.backspace = "indent,eol,start"

-- Concealer for Neorg and obsidian
opt.conceallevel = 2

-- Treesitter folds, all open by default
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99

-- Built-in netrw (oil replaces it, but keep it sane)
vim.g.netrw_keepdir = 0
vim.g.netrw_localcopydircmd = "cp -r"

-- For floating cmdline and messages
require("vim._core.ui2").enable({
	enable = true,
	msg = {
		targets = {
			[""] = "msg",
			empty = "cmd",
			bufwrite = "msg",
			confirm = "cmd",
			emsg = "pager",
			echo = "msg",
			echomsg = "msg",
			echoerr = "pager",
			completion = "cmd",
			list_cmd = "pager",
			lua_error = "pager",
			lua_print = "msg",
			progress = "pager",
			rpc_error = "pager",
			quickfix = "msg",
			search_cmd = "cmd",
			search_count = "cmd",
			shell_cmd = "pager",
			shell_err = "pager",
			shell_out = "pager",
			shell_ret = "msg",
			undo = "msg",
			verbose = "pager",
			wildlist = "cmd",
			wmsg = "msg",
			typed_cmd = "cmd",
		},
		cmd = { height = 0.5 },
		dialog = { height = 0.5 },
		msg = { height = 0.3, timeout = 5000 },
		pager = { height = 0.5 },
	},
})
