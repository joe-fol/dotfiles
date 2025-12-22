return {
  'eddyekofo94/gruvbox-flat.nvim',
  priority = 1000,
  enabled = true,
  config = function()
    vim.cmd [[colorscheme gruvbox-flat]]
    vim.api.nvim_set_hl(0, 'TelescopeBorder', { fg = '#928374' })
    vim.api.nvim_set_hl(0, 'TelescopePromptBorder', { fg = '#928374' })
    vim.api.nvim_set_hl(0, 'TelescopeResultsBorder', { fg = '#928374' })
    vim.api.nvim_set_hl(0, 'TelescopePreviewBorder', { fg = '#928374' })
  end,
}
