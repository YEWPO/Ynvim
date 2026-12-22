return {
  "github/copilot.vim",
  event = "InsertEnter",
  cmd = "Copilot",
  cond = function()
    return vim.fn.executable("node") == 1
  end,
  init = function()
    vim.g.copilot_no_tab_map = true
  end,
  config = function()
    -- The first FileType event has already fired when loading on InsertEnter.
    vim.fn["copilot#OnFileType"]()
    vim.keymap.set("i", "<C-j>", 'copilot#Accept("\\<CR>")', {
      expr = true,
      replace_keycodes = false,
      desc = "Accept Copilot suggestion",
    })
  end,
}
