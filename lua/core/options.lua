local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.winborder = "rounded"
opt.laststatus = 3
opt.showmode = false
opt.ruler = false
opt.scrolloff = 5
opt.sidescrolloff = 8
opt.wrap = false
opt.splitbelow = true
opt.splitright = true
opt.splitkeep = "screen"
opt.ignorecase = true
opt.smartcase = true
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.shiftround = true
opt.undofile = true
opt.updatetime = 250
opt.timeoutlen = 400
opt.completeopt = { "menu", "menuone", "noselect" }
opt.foldlevelstart = 99
opt.fillchars:append({ eob = " " })
opt.showmatch = true
opt.matchtime = 1

local icons = require("utils.icons").diagnostics
local severity = vim.diagnostic.severity
vim.diagnostic.config({
  severity_sort = true,
  update_in_insert = false,
  underline = true,
  virtual_text = { spacing = 3, prefix = "●", severity = { min = severity.WARN } },
  float = { border = "rounded", source = "if_many" },
  signs = {
    text = {
      [severity.ERROR] = icons.Error,
      [severity.WARN] = icons.Warn,
      [severity.INFO] = icons.Info,
      [severity.HINT] = icons.Hint,
    },
  },
})
