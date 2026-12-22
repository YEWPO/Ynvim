return {
  "hrsh7th/nvim-cmp",
  event = { "InsertEnter", "CmdlineEnter" },
  dependencies = { "hrsh7th/cmp-nvim-lsp", "hrsh7th/cmp-buffer", "hrsh7th/cmp-path", "hrsh7th/cmp-cmdline" },
  config = function()
    local cmp = require("cmp")
    local icons = require("utils.icons").kinds
    local labels = { buffer = "[Buffer]", nvim_lsp = "[LSP]", path = "[Path]", cmdline = "[Cmd]" }
    local function tab(direction)
      return cmp.mapping(function(fallback)
        local col = vim.fn.col(".") - 1
        if cmp.visible() then
          if direction == 1 then
            cmp.select_next_item()
          else
            cmp.select_prev_item()
          end
        elseif vim.snippet.active({ direction = direction }) then
          vim.snippet.jump(direction)
        elseif
          direction == 1
          and vim.bo.buftype ~= "prompt"
          and col > 0
          and vim.api.nvim_get_current_line():sub(col, col):match("%S")
        then
          cmp.complete()
        else
          fallback()
        end
      end, { "i", "s" })
    end
    cmp.setup({
      preselect = cmp.PreselectMode.None,
      snippet = {
        expand = function(args)
          vim.snippet.expand(args.body)
        end,
      },
      formatting = {
        format = function(entry, item)
          item.kind = (icons[item.kind] or "·") .. " " .. item.kind
          item.menu = labels[entry.source.name]
          return item
        end,
      },
      window = {
        completion = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered(),
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<CR>"] = cmp.mapping(function(fallback)
          if cmp.visible() and cmp.get_active_entry() then
            cmp.confirm({ behavior = cmp.ConfirmBehavior.Replace, select = false })
          else
            fallback()
          end
        end, { "i", "s" }),
        ["<Tab>"] = tab(1),
        ["<S-Tab>"] = tab(-1),
      }),
      sources = cmp.config.sources({ { name = "nvim_lsp" }, { name = "path" } }, { { name = "buffer" } }),
    })
    cmp.setup.cmdline({ "/", "?" }, {
      mapping = cmp.mapping.preset.cmdline(),
      sources = { { name = "buffer" } },
    })
    cmp.setup.cmdline(":", {
      mapping = cmp.mapping.preset.cmdline(),
      sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
      matching = { disallow_symbol_nonprefix_matching = false },
    })
  end,
}
