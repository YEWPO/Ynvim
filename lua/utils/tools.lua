local M = {}

-- Executable names can differ from both Mason packages and LSP configs.
M.servers = {
  clangd = "clangd",
  gopls = "gopls",
  rust_analyzer = "rust-analyzer",
  pyright = "pyright-langserver",
  lua_ls = "lua-language-server",
  bashls = "bash-language-server",
}
local formatters = { "clang-format", "rustfmt", "gofmt", "ruff", "stylua", "shfmt" }
local packages = { ["pyright-langserver"] = "pyright" }
local system = { rustfmt = "rustup component add rustfmt", gofmt = "install Go" }
local parsers = { "c", "cpp", "rust", "go", "gomod", "python", "lua", "bash" }

local function available(name)
  return vim.fn.executable(name) == 1
end

local function missing_parsers()
  return vim.tbl_filter(function(lang)
    local ok, loaded = pcall(vim.treesitter.language.add, lang)
    return not (ok and loaded)
  end, parsers)
end

function M.health()
  local lines = { "Ynvim  ·  Neovim " .. tostring(vim.version()) }
  local function section(title, names, missing)
    table.sort(names)
    table.insert(lines, "\n" .. title)
    for _, name in ipairs(names) do
      local path = vim.fn.exepath(name)
      table.insert(lines, ("  %-23s %s"):format(name, path ~= "" and path or missing))
    end
  end
  local absent = {}
  for name, plugin in pairs(require("lazy.core.config").plugins) do
    if not plugin._.installed then
      table.insert(absent, name)
    end
  end
  table.insert(
    lines,
    #absent == 0 and "Plugins installed" or "Missing plugins: " .. table.concat(absent, ", ")
  )
  local missing = missing_parsers()
  table.insert(
    lines,
    #missing == 0 and "Parsers installed" or "Missing parsers: " .. table.concat(missing, ", ")
  )
  section("Language servers", vim.tbl_values(M.servers), "missing")
  section("Formatters", vim.list_extend({}, formatters), "missing")
  section(
    "Dependencies",
    { "git", "rg", "node", "npm", "curl", "tar", "tree-sitter", "cc", "unzip" },
    "missing"
  )
  section("Optional", { "fd", "lazygit", "xclip", "wl-copy", "shellcheck" }, "unavailable")
  vim.api.nvim_echo({ { table.concat(lines, "\n") } }, true, {})
end

local function install_packages(names)
  local registry = require("mason-registry")
  registry.refresh(vim.schedule_wrap(function(success)
    if not success then
      vim.notify(
        "Mason registry refresh failed. Check :MasonLog and retry :YnvimInstall",
        vim.log.levels.ERROR
      )
      return
    end
    for _, name in ipairs(names) do
      local ok, pkg = pcall(registry.get_package, name)
      if not ok then
        vim.notify("Unknown Mason package: " .. name, vim.log.levels.ERROR)
      elseif not pkg:is_installing() and not pkg:is_installed() then
        pkg:install(
          {},
          vim.schedule_wrap(function(installed)
            if installed then
              vim.notify("Installed " .. name)
            else
              vim.notify("Failed to install " .. name .. ". See :MasonLog", vim.log.levels.ERROR)
            end
          end)
        )
      end
    end
  end))
end

local installing_parsers = false
function M.install()
  local missing = {}
  local tools = vim.list_extend(vim.tbl_values(M.servers), formatters)
  for _, name in ipairs(tools) do
    if not available(name) then
      if system[name] then
        vim.notify(name .. " missing: " .. system[name], vim.log.levels.WARN)
      else
        table.insert(missing, packages[name] or name)
      end
    end
  end
  if #missing > 0 then
    vim.notify("Checking Mason: " .. table.concat(missing, ", "))
    install_packages(missing)
  end

  local languages = missing_parsers()
  if #languages > 0 and not installing_parsers then
    installing_parsers = true
    require("nvim-treesitter")
      .install(languages, { summary = true })
      :await(vim.schedule_wrap(function(err, ok)
        installing_parsers = false
        if err or not ok then
          vim.notify(
            "Parser installation failed. Check :messages and :checkhealth nvim-treesitter",
            vim.log.levels.ERROR
          )
        end
      end))
  elseif #languages == 0 and #missing == 0 then
    vim.notify("All Mason tools and parsers are available")
  end
end

return M
