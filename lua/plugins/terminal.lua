local lazygit
local function toggle_git()
  if vim.fn.executable("lazygit") == 0 then
    vim.notify("Install lazygit to open the Git interface", vim.log.levels.WARN)
    return
  end
  if not lazygit then
    lazygit = require("toggleterm.terminal").Terminal:new({
      cmd = "lazygit",
      hidden = true,
      direction = "float",
      float_opts = { border = "rounded" },
    })
  end
  lazygit:toggle()
end

return {
  "akinsho/toggleterm.nvim",
  version = "*",
  cmd = "ToggleTerm",
  keys = {
    { "<leader>t", "<cmd>ToggleTerm<cr>", mode = { "n", "x" }, desc = "Toggle terminal" },
    { "<leader>g", toggle_git, desc = "LazyGit" },
  },
  opts = {
    direction = "float",
    float_opts = { border = "rounded" },
    shade_terminals = false,
  },
}
