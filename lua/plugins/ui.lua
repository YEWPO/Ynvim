local function wide()
  return vim.o.columns >= 100
end

return {
  { "nvim-tree/nvim-web-devicons", lazy = true },
  {
    "nvim-lualine/lualine.nvim",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = function()
      local icons = require("utils.icons").diagnostics
      return {
        options = {
          globalstatus = true,
          theme = vim.g.colors_name == "catppuccin-mocha" and "catppuccin-mocha" or "auto",
          section_separators = { left = "", right = "" },
          component_separators = { left = "│", right = "│" },
          disabled_filetypes = { statusline = { "dashboard" } },
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", { "diff", cond = wide } },
          lualine_c = {
            { "filename", path = 1, shorting_target = 50, symbols = { modified = "●", readonly = "" } },
            {
              "diagnostics",
              symbols = {
                error = icons.Error .. " ",
                warn = icons.Warn .. " ",
                info = icons.Info .. " ",
                hint = icons.Hint .. " ",
              },
            },
          },
          lualine_x = {
            {
              function()
                local names = {}
                for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
                  table.insert(names, client.name)
                end
                return table.concat(names, ", ")
              end,
              icon = "",
              cond = wide,
            },
            "filetype",
          },
          lualine_y = { { "progress", cond = wide } },
          lualine_z = { "location" },
        },
        extensions = { "nvim-tree", "toggleterm", "aerial" },
      }
    end,
  },
  {
    "akinsho/bufferline.nvim",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>bl", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
      { "<leader>bh", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous buffer" },
      { "<leader>ql", "<cmd>BufferLineCloseLeft<cr>", desc = "Close buffers to left" },
      { "<leader>qr", "<cmd>BufferLineCloseRight<cr>", desc = "Close buffers to right" },
    },
    opts = function()
      local theme = vim.g.colors_name == "catppuccin-mocha"
      return {
        highlights = theme and require("catppuccin.special.bufferline").get_theme() or nil,
        options = {
          indicator = { style = "underline" },
          separator_style = "thin",
          offsets = { { filetype = "NvimTree", text = "Explorer", text_align = "center" } },
          numbers = "ordinal",
          show_buffer_close_icons = false,
          show_close_icon = false,
          diagnostics = "nvim_lsp",
          always_show_bufferline = false,
        },
      }
    end,
  },
  {
    "rcarriga/nvim-notify",
    event = "VeryLazy",
    opts = {
      stages = "static",
      timeout = 2500,
      max_width = function()
        return math.floor(vim.o.columns * 0.55)
      end,
      max_height = function()
        return math.floor(vim.o.lines * 0.3)
      end,
    },
    config = function(_, opts)
      if #vim.api.nvim_list_uis() > 0 then
        local notify = require("notify")
        notify.setup(opts)
        vim.notify = notify
      end
    end,
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      delay = 250,
      win = { border = "rounded" },
      spec = {
        { "<leader>b", group = "Buffers" },
        { "<leader>c", group = "Code" },
        { "<leader>e", group = "Explorer" },
        { "<leader>f", group = "Find" },
        { "<leader>h", group = "Hop" },
        { "<leader>q", group = "Quit" },
        { "<leader>s", group = "Save" },
        { "<leader>w", group = "Windows" },
      },
    },
  },
}
