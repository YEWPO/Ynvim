if vim.fn.has("nvim-0.12") == 0 then
  vim.notify("Ynvim requires Neovim 0.12 or later", vim.log.levels.ERROR)
  return
end

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("core.options")
require("core.keymaps")
require("core.autocmds")
require("core.lazy")
