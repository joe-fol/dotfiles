# Use vim keybindings
bindkey -v

# Custom backward-delete-word
my-backward-delete-word() {
    local WORDCHARS='*?_-.[]~=/&;!#$%^(){}<>:,"'"'"
    zle backward-delete-word
}
zle -N my-backward-delete-word
bindkey '^W' my-backward-delete-word
