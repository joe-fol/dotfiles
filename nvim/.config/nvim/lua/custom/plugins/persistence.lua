return {
  "folke/persistence.nvim",
  event = "BufReadPre",
  opts = {
    dir = vim.fn.stdpath("data") .. "/sessions/",
    options = { "buffers", "curdir", "tabpages", "winsize" },
  },
}
-- vim: ts=2 sts=2 sw=2 et
