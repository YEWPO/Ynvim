local function on_attach(event)
  local function map(lhs, rhs, desc, mode)
    vim.keymap.set(mode or "n", lhs, rhs, { buffer = event.buf, desc = desc })
  end
  map("gd", vim.lsp.buf.definition, "Go to definition")
  map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "x" })
  map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
  map("<leader>ci", function()
    local filter = { bufnr = event.buf }
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
  end, "Toggle inlay hints")
end

return {
  {
    "mason-org/mason.nvim",
    lazy = false,
    opts = { ui = { border = "rounded" } },
    keys = { { "<leader>m", "<cmd>Mason<cr>", desc = "Mason tools" } },
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("YnvimLsp", { clear = true }),
        callback = on_attach,
      })
      vim.lsp.config("*", { capabilities = require("cmp_nvim_lsp").default_capabilities() })
      vim.lsp.config("clangd", { cmd = { "clangd", "--log=error" } })
      vim.lsp.config("lua_ls", {
        on_init = function(client)
          local root = client.config.root_dir
          if
            root
            and vim.uv.fs_realpath(root) == vim.uv.fs_realpath(vim.fn.stdpath("config"))
            and not vim.uv.fs_stat(root .. "/.luarc.json")
            and not vim.uv.fs_stat(root .. "/.luarc.jsonc")
          then
            client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
              runtime = { version = "LuaJIT" },
              workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
            })
          end
        end,
        settings = { Lua = {} },
      })
      local function enable_servers()
        for server, executable in pairs(require("utils.tools").servers) do
          if vim.fn.executable(executable) == 1 and not vim.lsp.is_enabled(server) then
            vim.lsp.enable(server)
          end
        end
      end
      enable_servers()
      require("mason-registry"):on("package:install:success", vim.schedule_wrap(enable_servers))
    end,
  },
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = { { "<leader>P", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics panel" } },
  },
}
