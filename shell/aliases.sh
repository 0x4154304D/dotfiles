# Shared aliases and small helpers for Bash and Zsh.
alias ya='yazi'
alias vim='nvim'
alias vi='nvim'
alias lg='lazygit'
alias s='fastfetch'
alias o='onefetch'
alias py='python3'

SSH_SOCKS_SOCKET="${TMPDIR:-/tmp}/ssh-socks-$UID"
export SSH_SOCKS_SOCKET

spo() {
  ssh -M -S "$SSH_SOCKS_SOCKET" -D 1080 -N -f "$@"
}

spf() {
  ssh -S "$SSH_SOCKS_SOCKET" -O exit "$@"
}

po() {
  export all_proxy='socks5h://127.0.0.1:1080'
  export http_proxy="$all_proxy"
  export https_proxy="$all_proxy"
  export ALL_PROXY="$all_proxy"
  export HTTP_PROXY="$all_proxy"
  export HTTPS_PROXY="$all_proxy"
}

pf() {
  unset all_proxy http_proxy https_proxy
  unset ALL_PROXY HTTP_PROXY HTTPS_PROXY
}
