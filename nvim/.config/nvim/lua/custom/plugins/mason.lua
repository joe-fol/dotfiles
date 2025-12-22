return {
  "williamboman/mason.nvim",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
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
      -- Formatters
      "stylua",
      "black",
      "isort",
      "prettier",
      "prettierd",
      "shfmt",

      -- Linters
      "eslint_d",
      "pylint",
      "luacheck",
      "markdownlint",
      "shellcheck",
      "yamllint",
    }

    -- Auto-install missing tools
    local mr = require("mason-registry")
    for _, tool in ipairs(ensure_installed) do
      local p = mr.get_package(tool)
      if not p:is_installed() then
        p:install()
      end
    end
  end,
}
