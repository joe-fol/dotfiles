# Useful functions

# Decode and uncompress PNC
pnc() {
  echo "$1" | base64 -d | zlib-flate -uncompress
}

# Create directory and cd into it
mkcd() {
    mkdir -p "$1" && cd "$1"
}
