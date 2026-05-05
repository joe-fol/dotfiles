# Agent Guidelines for Dotfiles Repository

## Setup & Installation
- Install packages: `brew bundle --file=Brewfile`
- Apply dotfiles: `stow nvim zsh` (or specific directories)
- Reload zsh: `source ~/.zshrc`
- Reload tmux: `<prefix>r` or `tmux source ~/.tmux.conf`

## Code Style - Lua (Neovim/Wezterm)
- **Indentation**: 2 spaces (never tabs)
- **Quotes**: Double quotes for strings
- **Modeline**: Include `-- vim: ts=2 sts=2 sw=2 et` at end of Neovim Lua files
- **Comments**: Use `--` for single-line, `--[[  ]]` for multi-line blocks
- **Naming**: snake_case for variables/functions, descriptive names
- **Organization**: Keep plugins modular in separate files under `lua/custom/plugins/`

## Code Style - Shell (Zsh/Bash)
- **Indentation**: 2 spaces
- **Quotes**: Double quotes for variables, single for literals
- **Modular**: Separate concerns (aliases.zsh, functions.zsh, etc.)
- **Safety**: Check file existence with `[[ -f ]]` before sourcing
- **Conventions**: Use `$HOME` over `~` in scripts, lowercase for local vars

## Keybinding Structure
- **<leader>c** - [c]ode actions (format, rename, diagnostics, organize imports)
- **<leader>f** - [f]ind (files, grep, buffers, help, symbols via snacks.picker)
- **<leader>u** - [u]i toggles (wrap, spell, format, numbers, inlay hints, blame)
- **<leader>h** - [h]unk/git operations (gitsigns)
- **<leader>b** - [b]uffer management (bufferline)
- **<leader>d** - [d]ebug (breakpoints, step, continue)
- **<leader>e** - [e]xplorer (snacks.explorer)
- **<leader>s** - [s]ession management (save, load, delete)
- **<leader>a** - [a]i actions (OpenCode via <C-a>, <C-x>)

## Language Support
- **TypeScript/JavaScript**: typescript-tools (LSP), prettierd (format), eslint_d (lint)
- **Terraform**: terraformls (LSP), terraform_fmt (format), tflint (lint) - Enhanced Treesitter highlighting with custom queries
- **Python**: pyright (LSP), black+isort (format), pylint (lint) - Treesitter highlighting temporarily disabled due to Neovim 0.11.5 compatibility
- **Bash/Shell**: bashls (LSP), shfmt (format), shellcheck (lint)
- **Lua**: lua_ls (LSP), stylua (format), luacheck (lint)

## Debugging
- **TypeScript/JS**: js-debug-adapter via nvim-dap
- **Python**: debugpy via nvim-dap-python
- **Bash**: bash-debug-adapter via nvim-dap
- **Keybindings**: F-keys or <leader>d* (e.g., <leader>db for breakpoint)

## Formatting & Linting
- **Format**: `<leader>cf` or auto-formats on save via conform.nvim
- **Toggle auto-format**: `<leader>uf` or `:FormatToggle`
- **Manual lint**: `<leader>cl` or `:Lint` command in Neovim
- **Organize imports**: `<leader>co` (TypeScript only)

## Key Conventions
- **Leader key**: Space (`<leader>` = space)
- **Theme**: Gruvbox Dark across all tools (nvim, tmux, wezterm)
- **Config locations**: `~/.config/` for modular configs, symlinked via stow
- **Plugin managers**: lazy.nvim (Neovim), tpm (Tmux), Homebrew (system)
- **Core plugins**: Snacks.nvim (picker, explorer, dashboard, sessions), Blink.cmp, Treesitter
- **Vi-mode**: Enabled everywhere (tmux, zsh via plugins)
