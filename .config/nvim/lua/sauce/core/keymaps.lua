local keymap = vim.keymap -- for conciseness
local opts = { noremap = true, silent = true }

----------------------- General Keymaps -------------------

-- Clear search highlighting (also with <Esc>)
keymap.set("n", "<leader>nh", "<cmd>nohl<CR>", { desc = "Clear search highlighting" })
keymap.set("n", "<Esc>", "<cmd>nohl<CR><Esc>", { desc = "Clear search highlighting" })

-- use jk to exit insert mode
keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })

-- keep insert-mode Tab as indentation, not snippet/completion navigation
keymap.set("i", "<Tab>", "<Tab>", { desc = "Insert tab" })

-- Do things without updating the registers
keymap.set("n", "x", '"_x')
keymap.set({ "n", "v" }, "<leader>p", '"0p', { desc = "Paste last yank" })
keymap.set("n", "<leader>P", '"0P', { desc = "Paste last yank above" })
keymap.set({ "n", "v" }, "<leader>c", '"_c', { desc = "Change (no yank)" })
keymap.set({ "n", "v" }, "<leader>C", '"_C', { desc = "Change to EOL (no yank)" })
keymap.set({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete (no yank)" })
keymap.set({ "n", "v" }, "<leader>D", '"_D', { desc = "Delete to EOL (no yank)" })

-- Delete a word backwards
keymap.set("n", "db", 'vb"_d')

-- Increment/decrement
keymap.set("n", "+", "<C-a>")
keymap.set("n", "-", "<C-x>")

-- Select all
keymap.set("n", "<C-a>", "gg<S-v>G", { desc = "Select all" })

-- Open a line without continuing a comment
keymap.set("n", "<leader>o", "o<Esc>^Da", vim.tbl_extend("force", opts, { desc = "Open line below (no comment)" }))
keymap.set("n", "<leader>O", "O<Esc>^Da", vim.tbl_extend("force", opts, { desc = "Open line above (no comment)" }))

-- Jumplist forward (<Tab> is taken by tabnext)
keymap.set("n", "<C-m>", "<C-i>", opts)

-- Better up/down (handles wrapped lines)
keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })

-- Reload config and restore the session
keymap.set("n", "ZR", "<cmd>restart<CR>", { desc = "Restart Neovim" })

----------------------- Window Navigation -------------------

-- NOTE: <C-h/j/k/l> handled by vim-tmux-navigator for seamless tmux integration

-- window management
keymap.set("n", "<leader>wv", "<C-w>v", { desc = "Split window vertically" })
keymap.set("n", "<leader>wh", "<C-w>s", { desc = "Split window horizontally" })
keymap.set("n", "<leader>we", "<C-w>=", { desc = "Make splits equal size" })
keymap.set("n", "<leader>wx", "<cmd>close<CR>", { desc = "Close current split" })
keymap.set("n", "<leader>ww", "<C-w>p", { desc = "Other Window", remap = true })
keymap.set("n", "<leader>wd", "<C-w>c", { desc = "Delete Window", remap = true })
keymap.set("n", "<leader>-", "<C-w>s", { desc = "Split Below", remap = true })
keymap.set("n", "<leader>|", "<C-w>v", { desc = "Split Right", remap = true })

-- craftzdog-style splits and window moves
keymap.set("n", "ss", "<cmd>split<CR>", vim.tbl_extend("force", opts, { desc = "Split below" }))
keymap.set("n", "sv", "<cmd>vsplit<CR>", vim.tbl_extend("force", opts, { desc = "Split right" }))
keymap.set("n", "sh", "<C-w>h", { desc = "Window left" })
keymap.set("n", "sk", "<C-w>k", { desc = "Window up" })
keymap.set("n", "sj", "<C-w>j", { desc = "Window down" })
keymap.set("n", "sl", "<C-w>l", { desc = "Window right" })

-- Resize windows with Ctrl+Arrow keys
keymap.set("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Increase Window Height" })
keymap.set("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Decrease Window Height" })
keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Decrease Window Width" })
keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase Window Width" })

----------------------- Tabs -------------------

keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" })
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" })
keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" })
keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" })
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" })
keymap.set("n", "te", "<cmd>tabedit<CR>", { desc = "New tab" })
keymap.set("n", "<Tab>", "<cmd>tabnext<CR>", vim.tbl_extend("force", opts, { desc = "Next tab" }))
keymap.set("n", "<S-Tab>", "<cmd>tabprev<CR>", vim.tbl_extend("force", opts, { desc = "Prev tab" }))

----------------------- Quickfix & Diagnostics Navigation -------------------

-- Quickfix navigation
keymap.set("n", "[q", "<cmd>cprev<CR>", { desc = "Previous Quickfix" })
keymap.set("n", "]q", "<cmd>cnext<CR>", { desc = "Next Quickfix" })
keymap.set("n", "[Q", "<cmd>cfirst<CR>", { desc = "First Quickfix" })
keymap.set("n", "]Q", "<cmd>clast<CR>", { desc = "Last Quickfix" })

-- Location list navigation
keymap.set("n", "[l", "<cmd>lprev<CR>", { desc = "Previous Location" })
keymap.set("n", "]l", "<cmd>lnext<CR>", { desc = "Next Location" })

-- Diagnostic navigation
local function diag_jump(count, severity)
	return function()
		vim.diagnostic.jump({ count = count, float = true, severity = severity })
	end
end
keymap.set("n", "[d", diag_jump(-1), { desc = "Previous Diagnostic" })
keymap.set("n", "]d", diag_jump(1), { desc = "Next Diagnostic" })
keymap.set("n", "[e", diag_jump(-1, vim.diagnostic.severity.ERROR), { desc = "Previous Error" })
keymap.set("n", "]e", diag_jump(1, vim.diagnostic.severity.ERROR), { desc = "Next Error" })
keymap.set("n", "[w", diag_jump(-1, vim.diagnostic.severity.WARN), { desc = "Previous Warning" })
keymap.set("n", "]w", diag_jump(1, vim.diagnostic.severity.WARN), { desc = "Next Warning" })

-- Diagnostic popup
keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })

----------------------- Better Editor Experience -------------------

-- Move lines up/down in visual mode
keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move Line Down" })
keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move Line Up" })

-- Better indenting (stay in visual mode)
keymap.set("v", "<", "<gv", { desc = "Indent Left" })
keymap.set("v", ">", ">gv", { desc = "Indent Right" })

keymap.set("n", "n", "nzzzv", { desc = "Next Search Result" })
keymap.set("n", "N", "Nzzzv", { desc = "Previous Search Result" })

-- Save file
keymap.set({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<CR><Esc>", { desc = "Save File" })

-- Quit shortcuts
keymap.set("n", "<leader>qq", "<cmd>qa<CR>", { desc = "Quit All" })

----------------------- Agent helpers -------------------

local editor = require("sauce.utils.editor")

keymap.set("n", "<leader>yf", editor.yank_relative_path_with_line, { desc = "Yank relative path with line" })
keymap.set("n", "<leader>yp", editor.yank_absolute_path_with_line, { desc = "Yank absolute path with line" })
keymap.set(
	"v",
	"<leader>cc",
	":<C-u>lua require('sauce.utils.editor').copy_as_codeblock()<CR>",
	{ desc = "Copy as Markdown code block" }
)
keymap.set("n", "<leader>j", editor.open_package_json, { desc = "Open package.json (float)" })
keymap.set("n", "<leader>bo", editor.delete_hidden_buffers, { desc = "Delete hidden buffers" })
