# Zim plugin manager and Zsh-only module configuration.

ZIM_HOME="${ZDOTDIR:-$HOME}/.zim"
ZIM_CONFIG_FILE="${DOTFILES_ROOT:-$HOME/.dotfiles}/zsh/zimrc"

# Download the plugin manager when missing. Do not execute a remote installer.
if [[ ! -r "$ZIM_HOME/zimfw.zsh" ]]; then
  mkdir -p "$ZIM_HOME"
  if (( $+commands[curl] )); then
    curl -fL --create-dirs -o "$ZIM_HOME/zimfw.zsh" \
      https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh
  elif (( $+commands[wget] )); then
    wget -O "$ZIM_HOME/zimfw.zsh" \
      https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh
  else
    print -u2 'zimfw: curl or wget is required for first-time setup'
  fi
fi

if [[ -r "$ZIM_HOME/zimfw.zsh" ]]; then
  zstyle ':zim:termtitle' format '%1~'

  ZSH_AUTOSUGGEST_MANUAL_REBIND=1
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
  ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20

  ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets)

  zstyle ':zim:duration-info' threshold 2
  zstyle ':completion:*' menu select
  zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
  zstyle ':completion:*' use-cache on
  zstyle ':completion:*' cache-path "$HOME/.zcompcache"
  zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
  zstyle ':zim:prompt-pwd' tail-count 2

  if [[ ! "$ZIM_HOME/init.zsh" -nt "$ZIM_CONFIG_FILE" ]]; then
    source "$ZIM_HOME/zimfw.zsh" init
  fi

  if [[ -r "$ZIM_HOME/init.zsh" ]]; then
    source "$ZIM_HOME/init.zsh"
  else
    print -u2 'zimfw: module initialization failed'
  fi
fi

# fzf-tab post-init configuration.
zstyle ':fzf-tab:*' switch-group '<' '>'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls -1 -G $realpath'
zstyle ':fzf-tab:*' fzf-flags --height=50%
