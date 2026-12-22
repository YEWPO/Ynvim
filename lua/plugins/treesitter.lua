return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    config = function()
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("YnvimTreesitter", { clear = true }),
        callback = function(event)
          if vim.bo[event.buf].buftype ~= "" then
            return
          end
          local lang = vim.treesitter.language.get_lang(event.match)
          if lang and pcall(vim.treesitter.start, event.buf, lang) then
            vim.wo[0][0].foldmethod = "expr"
            vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
          end
        end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = "BufReadPost",
    opts = { max_lines = 3, min_window_height = 20, trim_scope = "outer" },
  },
}
