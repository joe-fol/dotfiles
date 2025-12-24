return {
  "mfussenegger/nvim-lint",

  -- Lazy-load: Only load this plugin when opening or creating a file
  -- This improves startup time by not loading until actually needed
  event = { "BufReadPre", "BufNewFile" },

  config = function()
    local lint = require("lint")

    -- Map file types to their linters
    -- Each file type can have multiple linters (they'll run in order)
    -- These linters must be installed (via Mason in the other config)
    lint.linters_by_ft = {
      javascript = { "eslint_d" }, -- eslint_d is a fast daemon version of eslint
      typescript = { "eslint_d" },
      javascriptreact = { "eslint_d" }, -- For .jsx files
      typescriptreact = { "eslint_d" }, -- For .tsx files
      python = { "pylint" },
      lua = { "luacheck" },
      markdown = { "markdownlint" },
      sh = { "shellcheck" }, -- Bash/shell script linter
      yaml = { "yamllint" },
      terraform = { "tflint" },
      -- Add more as needed: filetype = { "linter_name" }
    }

    -- Create an autocommand group for linting
    -- The { clear = true } removes any existing autocommands in this group
    -- This prevents duplicate autocommands if the config is reloaded
    local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

    -- Set up automatic linting on these events:
    -- BufEnter: When you enter a buffer (switch to a file)
    -- BufWritePost: After saving a file
    -- InsertLeave: When you exit insert mode back to normal mode
    vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
      group = lint_augroup, -- Add this to our lint group
      callback = function()
        -- Safety check: Only lint if the file actually exists on disk
        -- vim.api.nvim_buf_get_name(0) gets the current buffer's filename
        -- vim.fn.filereadable checks if it's a real file (returns 1 if yes)
        -- This prevents errors when opening empty buffers or special buffers
        if vim.fn.filereadable(vim.api.nvim_buf_get_name(0)) == 1 then
          -- try_lint() attempts to run the appropriate linter for the current file type
          -- It's "try" because it won't error if no linter is configured
          lint.try_lint()
        end
      end,
    })

    -- Create a custom command ":Lint" for manual linting
    -- Useful when you want to re-run linting without triggering an autocmd event
    vim.api.nvim_create_user_command("Lint", function()
      lint.try_lint()
    end, { desc = "Trigger linting for current file" })
  end,
}
