local path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(path .. "/lua/lazy/init.lua") then
  if vim.fn.executable("git") == 0 then
    vim.notify("Install Git and restart Neovim to install lazy.nvim", vim.log.levels.ERROR)
    return
  end
  local output = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    path,
  })
  if vim.v.shell_error ~= 0 then
    vim.notify("Cannot install lazy.nvim. Check Git and your network.\n" .. output, vim.log.levels.ERROR)
    return
  end

  -- lazy.nvim restores other plugins from the lockfile, but bootstraps itself separately.
  local lockfile = vim.fn.stdpath("config") .. "/lazy-lock.json"
  if vim.fn.filereadable(lockfile) == 1 then
    local ok, lock = pcall(vim.json.decode, table.concat(vim.fn.readfile(lockfile), "\n"))
    local commit = ok and vim.tbl_get(lock, "lazy.nvim", "commit")
    if commit and commit:match("^%x+$") then
      vim.fn.system({ "git", "-C", path, "checkout", "--detach", commit })
      if vim.v.shell_error ~= 0 then
        vim.notify(
          "Could not restore locked lazy.nvim. Try :Lazy restore after reconnecting.",
          vim.log.levels.WARN
        )
      end
    end
  end
end
vim.opt.rtp:prepend(path)

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
require("lazy").setup({
  spec = { { import = "plugins" } },
  defaults = { lazy = true },
  concurrency = 6,
  install = { colorscheme = { "habamax" } },
  ui = { border = "rounded" },
  change_detection = { notify = false },
})
