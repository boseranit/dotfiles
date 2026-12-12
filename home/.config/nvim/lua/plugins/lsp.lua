return {
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      -- Prefer Pixi's Python tools over stale Mason executables.
      { "mason-org/mason.nvim", opts = { PATH = "append" } },
      "neovim/nvim-lspconfig",
      "saghen/blink.cmp",
    },
    opts = function()
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })
      vim.lsp.config("basedpyright", {
        settings = {
          basedpyright = {
            disableOrganizeImports = true,
            analysis = {
              typeCheckingMode = "basic",
            },
          },
        },
      })
      vim.lsp.config("ruff", {
        on_attach = function(client)
          client.server_capabilities.hoverProvider = false
        end,
      })
      vim.lsp.enable({ "basedpyright", "ruff" })

      local mason_servers = { "lua_ls" }
      if vim.fn.has("win32") == 1 then
        -- LLVM already supplies clangd alongside the parser compiler.
        vim.lsp.enable("clangd")
      else
        table.insert(mason_servers, "clangd")
      end

      return {
        automatic_enable = mason_servers,
        ensure_installed = mason_servers,
      }
    end,
    config = function(_, opts)
      local registry = require("mason-registry")
      if #registry.get_all_package_specs() == 0 then
        local ok, err = registry.refresh()
        if not ok then
          vim.notify("Unable to initialize the Mason registry: " .. tostring(err), vim.log.levels.ERROR)
          return
        end
      end

      require("mason-lspconfig").setup(opts)
    end,
  },
}
