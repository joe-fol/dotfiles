return {
  "mfussenegger/nvim-dap-python",
  dependencies = { "mfussenegger/nvim-dap" },
  ft = "python",
  config = function()
    -- Use Mason's debugpy
    local mason_path = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python"
    require("dap-python").setup(mason_path)
  end,
}
-- vim: ts=2 sts=2 sw=2 et
