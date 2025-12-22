-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Diagnostic keymaps
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Keybinds to make split navigation easier.
--
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- Buffer movements
vim.keymap.set("n", "L", ":BufferLineCycleNext<CR>", { silent = true, desc = "Next buffer" })
vim.keymap.set("n", "H", ":BufferLineCyclePrev<CR>", { silent = true, desc = "Previous buffer" })

-- Buffer management
vim.keymap.set("n", "<leader>bd", ":bdelete<CR>", { silent = true, desc = "[B]uffer [D]elete" })
vim.keymap.set("n", "<leader>bl", ":BufferLineCloseLeft<CR>", { silent = true, desc = "[B]uffer delete [L]eft" })
vim.keymap.set("n", "<leader>br", ":BufferLineCloseRight<CR>", { silent = true, desc = "[B]uffer delete [R]ight" })
vim.keymap.set("n", "<leader>bc", ":BufferLinePickClose<CR>", { silent = true, desc = "[B]uffer pick [C]lose" })
vim.keymap.set("n", "<leader>bp", ":BufferLinePick<CR>", { silent = true, desc = "[B]uffer [P]ick" })

-- Move buffers
vim.keymap.set("n", "<leader>b>", ":BufferLineMoveNext<CR>", { silent = true, desc = "[B]uffer move next" })
vim.keymap.set("n", "<leader>b<", ":BufferLineMovePrev<CR>", { silent = true, desc = "[B]uffer move prev" })

-- Pin/unpin buffer
vim.keymap.set("n", "<leader>bP", ":BufferLineTogglePin<CR>", { silent = true, desc = "[B]uffer toggle [P]in" })

-- Save buffer
vim.keymap.set("n", "<C-s>", ":w<CR>")
-- Quit keymaps
vim.keymap.set("n", "<leader>qq", ":qa<CR>", { silent = true, desc = "[Q]uit all" })
vim.keymap.set("n", "<leader>qw", ":wqa<CR>", { silent = true, desc = "[Q]uit all and [W]rite" })
vim.keymap.set("n", "<leader>qQ", ":qa!<CR>", { silent = true, desc = "[Q]uit all without saving" })
-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- vim: ts=2 sts=2 sw=2 et
