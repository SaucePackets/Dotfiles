local icons = Sauce.icons

local function apply_source_action(action_kind)
	return function()
		vim.lsp.buf.code_action({
			apply = true,
			context = {
				only = { action_kind },
				diagnostics = {},
			},
		})
	end
end

vim.diagnostic.config({
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	virtual_text = {
		spacing = 4,
		source = "if_many",
		prefix = "●",
	},
	float = {
		source = "if_many",
	},
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = icons.diagnostics.Error,
			[vim.diagnostic.severity.WARN] = icons.diagnostics.Warn,
			[vim.diagnostic.severity.HINT] = icons.diagnostics.Hint,
			[vim.diagnostic.severity.INFO] = icons.diagnostics.Info,
		},
	},
})

local keymap = vim.keymap

-- gd/gD/gr/gy are Snacks pickers (see snacks.lua)
keymap.set("n", "gI", function()
	local clients = vim.lsp.get_clients({ bufnr = 0, name = "vtsls" })
	if #clients == 0 then
		vim.lsp.buf.implementation()
		return
	end

	-- Jump to the real source instead of a .d.ts file
	local params = vim.lsp.util.make_position_params(0, "utf-16")
	clients[1]:request("workspace/executeCommand", {
		command = "typescript.goToSourceDefinition",
		arguments = { params.textDocument.uri, params.position },
	}, function(err, result)
		if err then
			vim.notify("goToSourceDefinition: " .. err.message, vim.log.levels.ERROR)
			return
		end
		if result and #result > 0 then
			vim.lsp.util.show_document(result[1], "utf-16", { focus = true })
		else
			vim.notify("No source definition found", vim.log.levels.INFO)
		end
	end, 0)
end, { desc = "Goto Source Definition / Implementation" })
keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover" })
keymap.set("n", "gK", vim.lsp.buf.signature_help, { desc = "Signature Help" })
keymap.set({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })
keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Rename Symbol" })

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("sauce-lsp-attach", { clear = true }),
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		local bufnr = args.buf
		if not client then
			return
		end

		if client:supports_method("textDocument/inlayHint") then
			vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
		end

		if client.name == "vtsls" then
			keymap.set("n", "<leader>ci", apply_source_action("source.addMissingImports.ts"), {
				buffer = bufnr,
				desc = "Add Missing Imports",
			})
			keymap.set("n", "<leader>co", apply_source_action("source.organizeImports"), {
				buffer = bufnr,
				desc = "Organize Imports",
			})
		end
	end,
})

local capabilities = {
	workspace = {
		fileOperations = {
			didRename = true,
			willRename = true,
		},
	},
}
vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(capabilities),
})

-- Per-server settings live in after/lsp/<name>.lua
vim.lsp.enable({
	"lua_ls",
	"vtsls",
	"eslint",
	"oxlint",
	"cssls",
	"tailwindcss",
	"rust_analyzer",
	"basedpyright",
})
