return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,
  lazy = false,
  opts = {
    flavour = "mocha",
    integrations = {
      aerial = true,
      cmp = true,
      dashboard = true,
      gitsigns = true,
      hop = true,
      indent_blankline = { enabled = true, scope_color = "surface2" },
      lsp_trouble = true,
      mason = true,
      notify = true,
      nvimtree = true,
      telescope = { enabled = true },
      treesitter_context = true,
      which_key = true,
    },
    custom_highlights = function(c)
      return {
        DashboardHeader = { fg = c.mauve, bold = true },
        DashboardIcon = { fg = c.blue },
        DashboardDesc = { fg = c.text },
        DashboardKey = { fg = c.peach, bold = true },
        DashboardFooter = { fg = c.overlay1, italic = true },
        FloatBorder = { fg = c.surface2, bg = c.mantle },
        MatchParen = { fg = c.peach, bg = c.surface1, bold = true },
      }
    end,
  },
  config = function(_, opts)
    local ok, err = pcall(function()
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin-mocha")
    end)
    if not ok then
      vim.cmd.colorscheme("habamax")
      vim.notify("Catppuccin unavailable: " .. tostring(err), vim.log.levels.WARN)
    end
  end,
}
