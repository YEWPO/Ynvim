return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    preview_config = { border = "rounded" },
    on_attach = function(buf)
      local gs = require("gitsigns")
      local function map(lhs, rhs, desc)
        vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
      end
      map("]h", function()
        gs.nav_hunk("next")
      end, "Next Git hunk")
      map("[h", function()
        gs.nav_hunk("prev")
      end, "Previous Git hunk")
      map("<leader>ch", gs.preview_hunk, "Preview Git hunk")
      map("<leader>cb", gs.blame_line, "Git blame line")
    end,
  },
}
