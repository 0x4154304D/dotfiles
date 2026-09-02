# Shared environment for Bash and Zsh.
# Keep this file compatible with both shells.
export LANG="${LANG:-en_US.UTF-8}"

if command -v nvim >/dev/null 2>&1; then
  export EDITOR=nvim
  export VISUAL=nvim
else
  export EDITOR=vi
  export VISUAL=vi
fi

if command -v rg >/dev/null 2>&1; then
  export FZF_DEFAULT_COMMAND='rg --files --hidden --glob "!.git"'
fi

# Rust mirrors.
export RUSTUP_DIST_SERVER="https://rsproxy.cn"
export RUSTUP_UPDATE_ROOT="https://rsproxy.cn/rustup"

# GnuPG pinentry needs the current terminal.
if [ -t 0 ]; then
  export GPG_TTY="$(tty)"
fi

# Machine-local overrides are intentionally not tracked.
if [ -r "$HOME/.shellrc.local" ]; then
  . "$HOME/.shellrc.local"
fi
