-- Custom tabline (replaces bufferline); one entry per tab, cycle with <Tab>/<S-Tab>
Sauce.tabline.setup()
vim.o.showtabline = 1
vim.o.tabline = "%!v:lua.require('sauce.utils.tabline').render()"
