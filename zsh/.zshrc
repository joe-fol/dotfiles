# Source all modular configs from ~/.config/
ZCONFIG="$HOME/.config"

# Load modules in order
[[ -f "$ZCONFIG/environment.zsh" ]] && source "$ZCONFIG/environment.zsh"
[[ -f "$ZCONFIG/history.zsh" ]] && source "$ZCONFIG/history.zsh"
[[ -f "$ZCONFIG/path.zsh" ]] && source "$ZCONFIG/path.zsh"
[[ -f "$ZCONFIG/completions.zsh" ]] && source "$ZCONFIG/completions.zsh"
[[ -f "$ZCONFIG/keybindings.zsh" ]] && source "$ZCONFIG/keybindings.zsh"
[[ -f "$ZCONFIG/functions.zsh" ]] && source "$ZCONFIG/functions.zsh"
[[ -f "$ZCONFIG/plugins.zsh" ]] && source "$ZCONFIG/plugins.zsh"
[[ -f "$ZCONFIG/aliases.zsh" ]] && source "$ZCONFIG/aliases.zsh"
[[ -f "$ZCONFIG/aliases-work.zsh" ]] && source "$ZCONFIG/aliases-work.zsh"
[[ -f "$ZCONFIG/prompt.zsh" ]] && source "$ZCONFIG/prompt.zsh"

# Local overrides (not in stow)
[[ -f "$ZCONFIG/local.zsh" ]] && source "$ZCONFIG/local.zsh"
