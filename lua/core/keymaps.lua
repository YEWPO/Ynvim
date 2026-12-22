local function map(lhs, rhs, desc, mode)
  vim.keymap.set(mode or "n", lhs, rhs, { desc = desc, silent = true })
end

map("<leader>ss", "<cmd>write<cr>", "Save file")
map("<leader>sq", "<cmd>wq<cr>", "Save and quit")
map("<leader>qq", "<cmd>quit<cr>", "Quit")
map("<leader>qa", "<cmd>qall<cr>", "Quit all")
map("<leader>qf", "<cmd>quit!<cr>", "Force quit")
map("<leader>qF", "<cmd>qall!<cr>", "Force quit all")
map("<leader>o", "o<esc>k", "Blank line below")
map("<leader>O", "O<esc>j", "Blank line above")
map("<leader>ws", "<cmd>split<cr>", "Split horizontally")
map("<leader>wv", "<cmd>vsplit<cr>", "Split vertically")
map("<leader>ww", "<C-w>w", "Switch window")
for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  map("<leader>w" .. key, "<C-w>" .. key, "Move " .. direction)
end
map("<leader>y", '"+y', "Copy to clipboard", "x")
map("<leader>p", '"+p', "Paste from clipboard")
map("<leader>cd", vim.diagnostic.open_float, "Line diagnostics")
map("<leader>bd", function()
  local buf = vim.api.nvim_get_current_buf()
  if vim.bo[buf].modified or vim.bo[buf].buftype ~= "" then
    vim.notify("Save changes or close this buffer explicitly with :bd", vim.log.levels.WARN)
    return
  end
  local replacement = vim.fn.bufnr("#")
  if vim.fn.buflisted(replacement) == 0 or replacement == buf then
    local others = vim.tbl_filter(function(info)
      return info.bufnr ~= buf and vim.bo[info.bufnr].buftype == ""
    end, vim.fn.getbufinfo({ buflisted = 1 }))
    replacement = others[1] and others[1].bufnr or vim.api.nvim_create_buf(true, false)
  end
  for _, win in ipairs(vim.fn.win_findbuf(buf)) do
    vim.api.nvim_win_set_buf(win, replacement)
  end
  vim.api.nvim_buf_delete(buf, {})
end, "Close buffer, keep splits")

for _, action in ipairs({ "Install", "Health" }) do
  vim.api.nvim_create_user_command("Ynvim" .. action, function()
    require("utils.tools")[action:lower()]()
  end, { desc = action .. " · Ynvim tools" })
end
