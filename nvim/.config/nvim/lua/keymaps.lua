-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Diagnostic keymaps
vim.keymap.set("n", "<leader>cq", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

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
vim.keymap.set("n", "<leader>bd", ":bdelete<CR>", { silent = true, desc = "[b]uffer [d]elete" })
vim.keymap.set("n", "<leader>bl", ":BufferLineCloseLeft<CR>", { silent = true, desc = "[b]uffer delete [l]eft" })
vim.keymap.set("n", "<leader>br", ":BufferLineCloseRight<CR>", { silent = true, desc = "[b]uffer delete [r]ight" })
vim.keymap.set("n", "<leader>bc", ":BufferLinePickClose<CR>", { silent = true, desc = "[b]uffer pick [c]lose" })
vim.keymap.set("n", "<leader>bp", ":BufferLinePick<CR>", { silent = true, desc = "[b]uffer [p]ick" })

-- Move buffers
vim.keymap.set("n", "<leader>b>", ":BufferLineMoveNext<CR>", { silent = true, desc = "[b]uffer move next" })
vim.keymap.set("n", "<leader>b<", ":BufferLineMovePrev<CR>", { silent = true, desc = "[b]uffer move prev" })

-- Pin/unpin buffer
vim.keymap.set("n", "<leader>bP", ":BufferLineTogglePin<CR>", { silent = true, desc = "[b]uffer toggle [P]in" })

-- New buffer
vim.keymap.set("n", "<leader>bn", ":enew<CR>", { silent = true, desc = "[b]uffer [n]ew" })
-- Save buffer
vim.keymap.set("n", "<C-s>", ":w<CR>")
-- Quit keymaps
vim.keymap.set("n", "<leader>qq", ":qa<CR>", { silent = true, desc = "Quit all" })
vim.keymap.set("n", "<leader>qw", ":wqa<CR>", { silent = true, desc = "Quit all and Write" })
vim.keymap.set("n", "<leader>qQ", ":qa!<CR>", { silent = true, desc = "Quit all without saving" })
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

-- ========================================
-- MNEMONIC KEYBINDING STRUCTURE
-- ========================================

-- [C]ode Actions (LSP)
vim.keymap.set("n", "<leader>cf", function()
  require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "[c]ode [f]ormat" })
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "[c]ode [a]ction" })
vim.keymap.set("n", "<leader>cr", function()
  -- Check if LSP is attached
  local clients = vim.lsp.get_clients({ bufnr = 0 })
  if #clients == 0 then
    vim.notify("No LSP server attached to buffer", vim.log.levels.WARN)
    return
  end

  -- Check if any client supports rename
  local supports_rename = false
  for _, client in ipairs(clients) do
    if client.server_capabilities.renameProvider then
      supports_rename = true
      break
    end
  end

  if not supports_rename then
    vim.notify("LSP server doesn't support rename", vim.log.levels.WARN)
    return
  end

  -- Perform rename
  vim.lsp.buf.rename()
end, { desc = "[c]ode [r]ename" })
vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "[c]ode [d]iagnostics (line)" })
vim.keymap.set("n", "<leader>cD", vim.diagnostic.setloclist, { desc = "[c]ode [D]iagnostics (buffer)" })
vim.keymap.set("n", "<leader>cl", "<cmd>Lint<cr>", { desc = "[c]ode [l]int" })
vim.keymap.set("n", "<leader>cq", vim.diagnostic.setloclist, { desc = "[c]ode [q]uickfix list" })
-- <leader>co for organize imports is set in LSP attach for typescript-tools

-- [F]ind (Snacks Picker - replaces Telescope)
vim.keymap.set("n", "<leader>ff", function()
  Snacks.picker.files()
end, { desc = "[f]ind [f]iles" })
vim.keymap.set("n", "<leader>fg", function()
  Snacks.picker.grep()
end, { desc = "[f]ind by [g]rep" })
vim.keymap.set("n", "<leader>fb", function()
  Snacks.picker.buffers()
end, { desc = "[f]ind [b]uffers" })
vim.keymap.set("n", "<leader>fh", function()
  Snacks.picker.help()
end, { desc = "[f]ind [h]elp" })
vim.keymap.set("n", "<leader>fr", function()
  Snacks.picker.recent()
end, { desc = "[f]ind [r]ecent files" })
vim.keymap.set("n", "<leader>fw", function()
  Snacks.picker.grep_word()
end, { desc = "[f]ind [w]ord (current)" })
vim.keymap.set("n", "<leader>fd", function()
  Snacks.picker.diagnostics()
end, { desc = "[f]ind [d]iagnostics" })
vim.keymap.set("n", "<leader>fs", function()
  Snacks.picker.lsp_symbols()
end, { desc = "[f]ind [s]ymbols (document)" })
vim.keymap.set("n", "<leader>fS", function()
  Snacks.picker.lsp_workspace_symbols()
end, { desc = "[f]ind [S]ymbols (workspace)" })
vim.keymap.set("n", "<leader>fc", function()
  Snacks.picker.commands()
end, { desc = "[f]ind [c]ommands" })
vim.keymap.set("n", "<leader>fk", function()
  Snacks.picker.keymaps()
end, { desc = "[f]ind [k]eymaps" })
vim.keymap.set("n", "<leader>fn", function()
  Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "[f]ind [n]eovim config files" })
vim.keymap.set("n", "<leader>/", function()
  Snacks.picker.grep_buffers()
end, { desc = "[/] search in open buffers" })
vim.keymap.set("n", "<leader><leader>", function()
  Snacks.picker.buffers()
end, { desc = "[ ] find existing buffers" })

-- [E]xplorer (Snacks Explorer - replaces Neo-tree)
vim.keymap.set("n", "<leader>e", function()
  Snacks.picker.explorer()
end, { desc = "[e]xplorer toggle" })

-- [S]ession Management (persistence.nvim)
vim.keymap.set("n", "<leader>ss", function()
  require("persistence").save()
end, { desc = "[s]ession [s]ave" })
vim.keymap.set("n", "<leader>sl", function()
  require("persistence").load()
end, { desc = "[s]ession [l]oad last" })
vim.keymap.set("n", "<leader>sd", function()
  require("persistence").stop()
end, { desc = "[s]ession [d]on't save current" })
vim.keymap.set("n", "<leader>sL", function()
  require("persistence").select()
end, { desc = "[s]ession se[L]ect any (picker)" })

-- [U]I Toggles
vim.keymap.set("n", "<leader>uw", function()
  vim.wo.wrap = not vim.wo.wrap
end, { desc = "[u]i [w]rap toggle" })
vim.keymap.set("n", "<leader>us", function()
  vim.wo.spell = not vim.wo.spell
end, { desc = "[u]i [s]pell toggle" })
vim.keymap.set("n", "<leader>uf", "<cmd>FormatToggle<cr>", { desc = "[u]i auto[f]ormat toggle" })
vim.keymap.set("n", "<leader>un", function()
  if vim.wo.number and vim.wo.relativenumber then
    vim.wo.relativenumber = false
  elseif vim.wo.number then
    vim.wo.number = false
  else
    vim.wo.number = true
    vim.wo.relativenumber = true
  end
end, { desc = "[u]i [n]umber toggle (relative/absolute/off)" })
vim.keymap.set("n", "<leader>ui", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }))
end, { desc = "[u]i [i]nlay hints toggle" })
vim.keymap.set("n", "<leader>ub", function()
  require("gitsigns").toggle_current_line_blame()
end, { desc = "[u]i git [b]lame toggle" })
vim.keymap.set("n", "<leader>ud", function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "[u]i [d]iagnostics toggle" })

-- [D]ebug (mnemonic alternatives to F-keys)
vim.keymap.set("n", "<leader>db", function()
  require("dap").toggle_breakpoint()
end, { desc = "[d]ebug [b]reakpoint toggle" })
vim.keymap.set("n", "<leader>dB", function()
  require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, { desc = "[d]ebug [b]reakpoint conditional" })
vim.keymap.set("n", "<leader>dc", function()
  require("dap").continue()
end, { desc = "[d]ebug [c]ontinue" })
vim.keymap.set("n", "<leader>di", function()
  require("dap").step_into()
end, { desc = "[d]ebug step [i]nto" })
vim.keymap.set("n", "<leader>do", function()
  require("dap").step_over()
end, { desc = "[d]ebug step [o]ver" })
vim.keymap.set("n", "<leader>dO", function()
  require("dap").step_out()
end, { desc = "[d]ebug step [O]ut" })
vim.keymap.set("n", "<leader>dt", function()
  require("dap").terminate()
end, { desc = "[d]ebug [t]erminate" })
vim.keymap.set("n", "<leader>du", function()
  require("dapui").toggle()
end, { desc = "[d]ebug [u]i toggle" })
vim.keymap.set("n", "<leader>dr", function()
  require("dap").repl.toggle()
end, { desc = "[d]ebug [r]epl toggle" })
-- F-keys still work from debug.lua config

-- Folding keybindings (za, zR, zM, etc. work by default)
-- Add visual reminder for which-key
vim.keymap.set("n", "zR", "zR", { desc = "Open all folds" })
vim.keymap.set("n", "zM", "zM", { desc = "Close all folds" })
vim.keymap.set("n", "za", "za", { desc = "Toggle fold" })

-- vim: ts=2 sts=2 sw=2 et

-- Diagnostic command to check LSP rename capability
vim.api.nvim_create_user_command("CheckRename", function()
  local clients = vim.lsp.get_clients({ bufnr = 0 })

  if #clients == 0 then
    print("❌ No LSP servers attached to this buffer")
    print("   Run :LspInfo to see why")
    return
  end

  print("📋 LSP Servers attached to buffer:")
  for _, client in ipairs(clients) do
    print("  • " .. client.name)
    if client.server_capabilities.renameProvider then
      print("    ✅ Supports rename")
    else
      print("    ❌ Does NOT support rename")
    end
  end

  print("\n💡 To rename: Place cursor on a variable and press <leader>cr or <leader>rn")
end, {
  desc = "Check LSP rename capability for current buffer",
})
