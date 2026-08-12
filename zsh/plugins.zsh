# ---------------------
# Zim plugin manager
# ---------------------

ZIM_HOME=${ZIM_HOME:-${ZDOTDIR:-${HOME}}/.zim}
ZIM_CONFIG_FILE=${ZIM_CONFIG_FILE:-${ZDOTDIR:-${HOME}}/.zimrc}

if [[ ! -r $ZIM_HOME/init.zsh ]]; then
  [[ -o interactive ]] && print -u2 "Zim is not initialized; run ${DOTFILES_ROOT:-$HOME/.dotfiles}/bootstrap.sh --zim"
  return
fi

# --------------------
# Module configuration
# --------------------
# These must be set BEFORE sourcing init.zsh.

#
# input
#

#zstyle ':zim:input' double-dot-expand yes

#
# termtitle
#

zstyle ':zim:termtitle' format '%1~'

#
# zsh-autosuggestions
#

ZSH_AUTOSUGGEST_MANUAL_REBIND=1
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=100
#ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=242'

#
# fast-syntax-highlighting
#

ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets)
#typeset -A ZSH_HIGHLIGHT_STYLES
#ZSH_HIGHLIGHT_STYLES[comment]='fg=242'

#
# completion
#

zstyle ':completion:*' menu no
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' use-cache on
zstyle ':completion::complete:*' cache-path "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompcache"
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*:git-checkout:*' sort false

# ------------------
# Initialize modules
# ------------------

if [[ ! $ZIM_HOME/init.zsh -nt $ZIM_CONFIG_FILE ]]; then
  [[ -o interactive ]] && print -u2 "Zim configuration changed; run 'zimfw install'"
fi
source "$ZIM_HOME/init.zsh"

# ------------------------------
# Post-init module configuration
# ------------------------------

#
# fzf-tab
#

zstyle ':fzf-tab:*' switch-group '<' '>'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls -1 --color=always $realpath'
zstyle ':fzf-tab:*' fzf-flags --height=50%
[[ -n $TMUX ]] && zstyle ':fzf-tab:*' fzf-command ftb-tmux-popup
