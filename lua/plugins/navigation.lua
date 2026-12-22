return {
  {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>eo", "<cmd>NvimTreeOpen<cr>", desc = "Open explorer" },
      { "<leader>ec", "<cmd>NvimTreeClose<cr>", desc = "Close explorer" },
      { "<leader>ee", "<cmd>NvimTreeToggle<cr>", desc = "Toggle explorer" },
      { "<leader>ef", "<cmd>NvimTreeFindFile<cr>", desc = "Reveal current file" },
    },
    opts = {
      disable_netrw = true,
      hijack_netrw = false,
      sort = { sorter = "case_sensitive" },
      update_focused_file = { enable = true },
      view = {
        width = function()
          return math.min(40, math.max(22, math.floor(vim.o.columns * 0.25)))
        end,
      },
      renderer = { group_empty = true, indent_markers = { enable = true }, highlight_git = "name" },
      filters = { dotfiles = false, custom = { "^\\.git$", "^nvim\\.log$" } },
      git = { ignore = false },
    },
  },
  {
    "nvim-telescope/telescope.nvim",
    version = "*",
    cmd = "Telescope",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Find text" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find buffer" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Find help" },
      { "<leader>fo", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
      { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Document symbols" },
      { "<leader>fw", "<cmd>Telescope grep_string<cr>", desc = "Find current word" },
    },
    opts = {
      defaults = {
        prompt_prefix = "   ",
        selection_caret = "▍ ",
        sorting_strategy = "ascending",
        layout_strategy = "horizontal",
        layout_config = {
          width = 0.9,
          height = 0.8,
          horizontal = { prompt_position = "top", preview_cutoff = 100, preview_width = 0.52 },
        },
        path_display = { "truncate" },
      },
    },
  },
  {
    "smoka7/hop.nvim",
    version = "*",
    opts = {},
    keys = {
      { "<leader>hw", "<cmd>HopWord<cr>", desc = "Hop to word" },
      { "<leader>hl", "<cmd>HopLine<cr>", desc = "Hop to line" },
      { "<leader>hp", "<cmd>HopPattern<cr>", desc = "Hop to pattern" },
    },
  },
  {
    "stevearc/aerial.nvim",
    opts = {},
    keys = {
      { "<leader>A", "<cmd>AerialToggle!<cr>", desc = "Symbol outline" },
      { "[a", "<cmd>AerialPrev<cr>", desc = "Previous symbol" },
      { "]a", "<cmd>AerialNext<cr>", desc = "Next symbol" },
    },
  },
}
