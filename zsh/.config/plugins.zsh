# Oh-My-Zsh
export ZSH="$HOME/.oh-my-zsh"
plugins=(
    git
)
source $ZSH/oh-my-zsh.sh

# Homebrew plugins
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# FZF
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
