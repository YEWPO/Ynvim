local group = vim.api.nvim_create_augroup("Ynvim", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  callback = function()
    local highlight = vim.hl.hl_op or vim.hl.on_yank
    highlight({ timeout = 150 })
  end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  group = group,
  callback = function(event)
    if vim.bo[event.buf].buftype ~= "" or vim.bo[event.buf].filetype == "gitcommit" then
      return
    end
    local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
    if mark[1] > 1 and mark[1] <= vim.api.nvim_buf_line_count(event.buf) then
      vim.api.nvim_win_set_cursor(0, mark)
    end
  end,
})

vim.api.nvim_create_autocmd("TermOpen", {
  group = group,
  callback = function(event)
    vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { buffer = event.buf, desc = "Terminal normal mode" })
  end,
})
