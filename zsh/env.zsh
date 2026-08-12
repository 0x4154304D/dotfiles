# You may need to manually set your language environment
export LANG=en_US.UTF-8

# Keep PATH entries ordered and unique when this file is sourced repeatedly.
typeset -U path PATH
path=(
  "$HOME/.local/bin"
  "$HOME/.cargo/bin"
  /opt/homebrew/bin
  /opt/homebrew/opt/llvm/bin
  /opt/maven/bin
  /opt/node/bin
  $path
)

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vi'
  export VISUAL='vi'
else
  export EDITOR='nvim'
  export VISUAL='nvim'
fi
# set fzf default command
if (( ${+commands[rg]} )); then
  export FZF_DEFAULT_COMMAND='rg --files'
fi
# Maven
export MAVEN_HOME=/opt/maven
# Nodejs
export NODE_HOME=/opt/node
# Rust
export RUSTUP_DIST_SERVER="https://rsproxy.cn"
export RUSTUP_UPDATE_ROOT="https://rsproxy.cn/rustup"
# GnuPG pinentry
if [[ -n $TTY ]]; then
  export GPG_TTY=$TTY
fi
# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init.zsh 2>/dev/null || :

# Load Conda's relatively expensive shell hook only when Conda is first used.
export CONDA_HOME="${CONDA_HOME:-$HOME/miniconda3}"
conda() {
  local conda_exe="$CONDA_HOME/bin/conda"
  local conda_hook

  if [[ ! -x $conda_exe ]]; then
    print -u2 "conda: executable not found at $conda_exe"
    return 127
  fi

  conda_hook="$($conda_exe shell.zsh hook 2>/dev/null)" || {
    print -u2 "conda: failed to initialize the Zsh hook"
    return 1
  }

  unfunction conda
  eval "$conda_hook"
  unset conda_hook
  conda "$@"
}
