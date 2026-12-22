return {
  "stevearc/conform.nvim",
  cmd = { "Format", "FormatToggle", "ConformInfo" },
  keys = {
    { "<leader>cf", ":Format<cr>", mode = { "n", "x" }, desc = "Format code" },
    { "<leader>cF", "<cmd>FormatToggle<cr>", desc = "Toggle format on save" },
  },
  opts = {
    formatters_by_ft = {
      c = { "clang-format" },
      cpp = { "clang-format" },
      rust = { "rustfmt" },
      go = { "gofmt" },
      python = { "ruff_format" },
      lua = { "stylua" },
      sh = { "shfmt" },
      bash = { "shfmt" },
    },
    default_format_opts = { lsp_format = "fallback", timeout_ms = 2000 },
    format_on_save = function(buf)
      if vim.b[buf].ynvim_autoformat and vim.bo[buf].buftype == "" then
        return { timeout_ms = 1000 }
      end
    end,
  },
  config = function(_, opts)
    local conform = require("conform")
    conform.setup(opts)
    vim.api.nvim_create_user_command("Format", function(args)
      local range
      if args.range > 0 then
        local last = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, false)[1]
        range = { start = { args.line1, 0 }, ["end"] = { args.line2, #last } }
      end
      conform.format({ range = range })
    end, { range = true, desc = "Format buffer or selected lines" })
    vim.api.nvim_create_user_command("FormatToggle", function()
      vim.b.ynvim_autoformat = not vim.b.ynvim_autoformat
      vim.notify("Format on save: " .. (vim.b.ynvim_autoformat and "on" or "off"))
    end, { desc = "Toggle format on save for this buffer" })
  end,
}
