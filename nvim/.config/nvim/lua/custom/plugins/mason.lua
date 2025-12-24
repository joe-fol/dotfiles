return {
  "williamboman/mason.nvim",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  config = function()
    require("mason").setup({
      ui = {
        border = "rounded",
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    })

    -- Ensure these tools are installed
    local ensure_installed = {
      -- LSP Servers (using lspconfig names - mason-tool-installer handles translation)
      "lua_ls",
      "terraformls",
      "pyright",
      "bashls",
      -- typescript-tools installs separately, not via mason

      -- Formatters
      "stylua",
      "black",
      "isort",
      "prettierd",
      "shfmt",

      -- Linters
      "eslint_d",
      "tflint",
      "pylint",
      "shellcheck",
      "yamllint",
      "markdownlint",
      "luacheck",
    }

    -- Use mason-tool-installer (handles name translation automatically!)
    require("mason-tool-installer").setup({
      ensure_installed = ensure_installed,
      auto_update = false,
      run_on_start = true,
    })
  end,
}
