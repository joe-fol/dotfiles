# Config editing
alias zshconfig="nvim ~/dotfiles/zsh/.zshrc"
alias aeroconf="nvim ~/.config/aerospace/aerospace.toml"
alias wezconf="nvim ~/.wezterm.lua"

# Modern replacements
alias ls='eza'
alias ll='eza -l --icons'
alias lt='eza --tree'
alias cat='bat'
alias rip='rip -i'

# Git
alias stash='git stash'
alias pop='git stash pop'
alias gcom='git checkout main'

# Lazy tools
alias lzd='docker run --rm -it -v /var/run/docker.sock:/var/run/docker.sock -v /yourpath/config:/.config/jesseduffield/lazydocker lazyteam/lazydocker'
alias lzg='lazygit'
alias lazyvim='NVIM_APPNAME="nvim.bak" nvim'

# Misc
alias doit='cd ~/.local/bin && ./dooit'
alias unlockDb='cd ~/.var/app/com.jetbrains.DataGrip/config/JetBrains/DataGrip2023.2/ && rm .lock'

# Docker
alias dps="docker ps"
alias drm="docker rm"
alias drmf="docker rm -f $(docker ps -a -q)"
alias dpsa="docker ps -a"
alias dlog="docker logs"
alias dkill="docker kill"
alias dimg="docker images"

# AWS Vault
alias avl="aws-vault login"
alias avls="aws-vault list"
