if vim.loader then
	vim.loader.enable()
end

_G.Sauce = require("sauce.utils")
require("sauce.core")
require("sauce.plugins")

-- Akane: lets file links in Akane open in this running Neovim / Neovide
pcall(vim.fn.serverstart, vim.fn.expand("~/.local/state/nvim/akane.sock"))
