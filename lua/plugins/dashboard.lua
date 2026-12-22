return {
  "nvimdev/dashboard-nvim",
  event = "VimEnter",
  cmd = "Dashboard",
  opts = function()
    local compact = vim.o.lines < 28 or vim.o.columns < 60
    local header = compact and { "", "Y N V I M", "" }
      or {
        [[██╗   ██╗███╗   ██╗██╗   ██╗██╗███╗   ███╗]],
        [[╚██╗ ██╔╝████╗  ██║██║   ██║██║████╗ ████║]],
        [[ ╚████╔╝ ██╔██╗ ██║██║   ██║██║██╔████╔██║]],
        [[  ╚██╔╝  ██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║]],
        [[   ██║   ██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║]],
        [[   ╚═╝   ╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝]],
        "",
        "",
      }
    local center = {
      { icon = "  ", desc = "New file          ", key = "n", action = "enew" },
      { icon = "  ", desc = "Find files        ", key = "p", action = "Telescope find_files" },
      { icon = "  ", desc = "Recent files      ", key = "f", action = "Telescope oldfiles" },
      { icon = "  ", desc = "Find text         ", key = "g", action = "Telescope live_grep" },
      { icon = "  ", desc = "File explorer     ", key = "e", action = "NvimTreeOpen" },
      { icon = "  ", desc = "Update plugins    ", key = "u", action = "Lazy sync" },
      { icon = "  ", desc = "Quit              ", key = "q", action = "quit" },
    }
    if not compact and vim.o.lines >= 32 then
      for _, path in ipairs(vim.v.oldfiles) do
        if vim.fn.filereadable(path) == 1 and not path:find("%c") then
          local name = vim.fn.fnamemodify(path, ":t")
          if vim.fn.strdisplaywidth(name) > 18 then
            name = vim.fn.strcharpart(name, 0, 8) .. "…"
          end
          table.insert(center, 4, {
            icon = "  ",
            desc = name .. (" "):rep(18 - vim.fn.strdisplaywidth(name)),
            key = "1",
            action = ("vim.cmd.edit(vim.fn.fnameescape(%q))"):format(path),
          })
          break
        end
      end
    end
    return {
      theme = "doom",
      config = {
        vertical_center = true,
        header = header,
        center = center,
        footer = function()
          local stats = require("lazy").stats()
          return {
            ("Neovim %s   ·   %d plugins   ·   %.1f ms"):format(
              vim.version().major .. "." .. vim.version().minor,
              stats.count,
              stats.startuptime
            ),
          }
        end,
      },
    }
  end,
}
