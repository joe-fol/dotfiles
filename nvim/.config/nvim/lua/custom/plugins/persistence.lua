return {
  "folke/persistence.nvim",
  event = "BufReadPre",
  opts = {
    dir = vim.fn.stdpath("data") .. "/sessions/",
    options = { "buffers", "curdir", "tabpages", "winsize" },
    pre_save = function()
      -- Close empty buffers before saving session
      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if
          vim.api.nvim_buf_is_loaded(buf)
          and vim.api.nvim_buf_get_name(buf) == ""
          and vim.bo[buf].buftype == ""
          and not vim.bo[buf].modified
        then
          vim.api.nvim_buf_delete(buf, { force = false })
        end
      end
    end,
  },
}
-- vim: ts=2 sts=2 sw=2 et
