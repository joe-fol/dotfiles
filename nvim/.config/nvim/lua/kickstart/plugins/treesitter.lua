return {
  { -- Highlight, edit, and navigate code
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    main = "nvim-treesitter.configs", -- Sets main module to use for opts
    -- [[ Configure Treesitter ]] See `:help nvim-treesitter`
    opts = {
      ensure_installed = {
        "bash",
        "c",
        "diff",
        "html",
        "lua",
        "luadoc",
        "markdown",
        "markdown_inline",
        "query",
        "vim",
        "vimdoc",
        "typescript",
        "tsx",
        "javascript",
        "jsdoc",
        "python",
        "json",
        "yaml",
        "terraform",
        "hcl",
      },
      auto_install = true,
      highlight = {
        enable = true,
        disable = { "python" }, -- Temporary: Python parser has except* query issue (Python 3.11+)
        additional_vim_regex_highlighting = { "ruby", "python" }, -- Use regex for Python until parser fixed
      },
      indent = { enable = true, disable = { "ruby" } },
      -- Enable incremental selection
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<C-space>",
          node_incremental = "<C-space>",
          scope_incremental = false,
          node_decremental = "<bs>",
        },
      },
    },
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)

      -- Enable treesitter-based folding
      vim.opt.foldmethod = "expr"
      vim.opt.foldexpr = "nvim_treesitter#foldexpr()"
      vim.opt.foldenable = true -- Enable folding (za to toggle)
      vim.opt.foldlevel = 99 -- Start with all folds open
    end,
  },
}
-- vim: ts=2 sts=2 sw=2 et
