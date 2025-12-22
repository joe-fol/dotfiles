#Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export PATH="$HOME/.local/share/bob/nvim-bin:$PATH"


plugins=(
    git
)

pnc() {
  echo "$1" | base64 -d | zlib-flate -uncompress
}

export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm

source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $ZSH/oh-my-zsh.sh

# config
alias zshconfig="nvim ~/.zshrc"
alias ohmyzsh="nvim ~/.oh-my-zsh"
alias aeroconf="nvim ~/.config/aerospace/aerospace.toml"
alias wezconf="nvim ~/.wezterm.lua"

# misc
export PATH="/usr/share/code/bin:$PATH"
export PATH="/home/joe/.local/bin:$PATH"
export EDITOR="vim"

## docker alias
alias dps="docker ps"
alias drm="docker rm"
alias drmf="docker rm -f $(docker ps -a -q)"
alias dpsa="docker ps -a"
alias dlog="docker logs"
alias dkill="docker kill"

## aws-vault alias
alias avl="aws-vault login"
alias avls="aws-vault list"


## backward-delete-word

my-backward-delete-word() {
    local WORDCHARS='*?_-.[]~=/&;!#$%^(){}<>:,"'"'"
    zle backward-delete-word
}
zle -N my-backward-delete-word
bindkey '^W' my-backward-delete-word

## lazy*
alias lzd='docker run --rm -it -v /var/run/docker.sock:/var/run/docker.sock -v /yourpath/config:/.config/jesseduffield/lazydocker lazyteam/lazydocker'
alias lzg='lazygit'

## Go path
export GOPATH=$HOME/go
export PATH=$PATH:/usr/local/go/bin:$GOPATH/bin

## exa
alias ls='eza'
alias ll='eza -l --icons'
alias lt='eza --tree'

## rip
alias rip='rip -i'

## bat
alias cat='bat'

## git
alias stash='git stash'
alias pop='git stash pop'
alias gcom='git checkout main'

## dooit
alias doit='cd ~/.local/bin && ./dooit'

## datagrip
alias unlockDb='cd ~/.var/app/com.jetbrains.DataGrip/config/JetBrains/DataGrip2023.2/ && rm .lock'

export PATH="$HOME/bin:$PATH"


# ## starship prompt
eval "$(starship init zsh)"

# Created by `pipx` on 2024-09-23 13:57:35
export PATH="$PATH:/Users/joefolkard/.local/bin"

stty sane

[ -s ~/.luaver/luaver ] && . ~/.luaver/luaver


#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"


alias lazyvim='NVIM_APPNAME="nvim.bak" nvim'

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
