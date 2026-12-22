return {
  { "nvim-mini/mini.pairs", event = "InsertEnter", opts = {} },
  {
    "nvim-mini/mini.surround",
    event = { "BufReadPost", "BufNewFile", "VeryLazy" },
    opts = {
      mappings = {
        add = "gsa",
        delete = "gsd",
        find = "gsf",
        find_left = "gsF",
        highlight = "gsh",
        replace = "gsr",
        update_n_lines = "gsn",
      },
    },
  },
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      indent = { char = "│" },
      scope = { show_start = false, show_end = false },
      exclude = { filetypes = { "help", "dashboard", "NvimTree", "lazy", "mason", "aerial", "Trouble" } },
    },
  },
  {
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "TodoTelescope",
    keys = { { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Find TODO comments" } },
    opts = {},
  },
}
