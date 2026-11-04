local TS = require("nvim-treesitter")

local languages = {
	"astro",
	"bash",
	"c",
	"cpp",
	"css",
	"diff",
	"dockerfile",
	"gitignore",
	"graphql",
	"html",
	"javascript",
	"jsdoc",
	"json",
	"json5",
	"lua",
	"luadoc",
	"markdown",
	"markdown_inline",
	"python",
	"query",
	"regex",
	"rust",
	"scss",
	"sql",
	"swift",
	"toml",
	"tsx",
	"typescript",
	"vim",
	"vimdoc",
	"xml",
	"yaml",
}

TS.setup({
	install_dir = vim.fn.stdpath("data") .. "/site",
})
TS.install(languages)

vim.treesitter.language.register("json5", "jsonc")
vim.treesitter.language.register("bash", "sh")

-- MDX has no parser of its own; render it with the Markdown one.
vim.filetype.add({
	extension = {
		mdx = "mdx",
	},
})
vim.treesitter.language.register("markdown", "mdx")

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("sauce-treesitter-start", { clear = true }),
	callback = function(ev)
		local lang = vim.treesitter.language.get_lang(ev.match)
		if not lang or not vim.treesitter.language.add(lang) then
			return
		end

		if not vim.treesitter.highlighter.active[ev.buf] then
			vim.treesitter.start(ev.buf, lang)
		end

		vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
})

-- Auto close/rename JSX & HTML tags
require("nvim-ts-autotag").setup()
