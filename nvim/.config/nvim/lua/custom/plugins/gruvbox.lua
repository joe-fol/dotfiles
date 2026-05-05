return {
  "eddyekofo94/gruvbox-flat.nvim",
  priority = 1000,
  enabled = true,
  config = function()
    -- Apply colorscheme
    vim.cmd([[colorscheme gruvbox-flat]])

    -- Apply Telescope borders
    vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = "#928374" })
    vim.api.nvim_set_hl(0, "TelescopePromptBorder", { fg = "#928374" })
    vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { fg = "#928374" })
    vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { fg = "#928374" })

    -- Snacks-inspired language-specific highlights for consistency
    -- Core languages from your Treesitter config
    -- local languages = { "javascript", "typescript", "python", "lua", "terraform", "bash", "json", "yaml" }

    -- Apply language-specific highlights to match Snacks picker
    -- for _, lang in ipairs(languages) do
    --   -- Variables: soft cream
    --   vim.api.nvim_set_hl(0, '@variable.' .. lang, { fg = '#e2cca9' })
    --   vim.api.nvim_set_hl(0, '@variable.builtin.' .. lang, { fg = '#a7c080' })
    --   vim.api.nvim_set_hl(0, '@variable.member.' .. lang, { fg = '#83b6af' })
    --
    --   -- Properties/Keys: soft orange
    --   vim.api.nvim_set_hl(0, '@property.' .. lang, { fg = '#e69875' })
    --
    --   -- Strings: green
    --   vim.api.nvim_set_hl(0, '@string.' .. lang, { fg = '#a7c080' })
    --
    --   -- Keywords: soft red
    --   vim.api.nvim_set_hl(0, '@keyword.' .. lang, { fg = '#e67e80' })
    --   vim.api.nvim_set_hl(0, '@keyword.type.' .. lang, { fg = '#e67e80' })
    --
    --   -- Functions: aqua
    --   vim.api.nvim_set_hl(0, '@function.' .. lang, { fg = '#7fbbb3' })
    --
    --   -- Numbers: purple
    --   vim.api.nvim_set_hl(0, '@number.' .. lang, { fg = '#d699b6' })
    --
    --   -- Operators: yellow
    --   vim.api.nvim_set_hl(0, '@operator.' .. lang, { fg = '#e5c463' })
    -- end
    --
    -- Generic fallbacks
    -- vim.api.nvim_set_hl(0, "@variable", { fg = "#e2cca9" })
    -- vim.api.nvim_set_hl(0, "@variable.builtin", { fg = "#a7c080" })
    -- vim.api.nvim_set_hl(0, "@variable.member", { fg = "#83b6af" })
    -- vim.api.nvim_set_hl(0, "@property", { fg = "#e69875" })
    -- vim.api.nvim_set_hl(0, "@string", { fg = "#a7c080" })
    -- vim.api.nvim_set_hl(0, "@number", { fg = "#d699b6" })
    -- vim.api.nvim_set_hl(0, "@keyword.type", { fg = "#e67e80" })
  end,
}
