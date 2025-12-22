# Environment variables
export EDITOR="vim"

# Go
export GOPATH=$HOME/go
eval "$(mise activate zsh)"
# SDKMAN (must be at end of environment setup)
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# Luaver
[ -s ~/.luaver/luaver ] && . ~/.luaver/luaver

# Fix terminal issues
stty sane
