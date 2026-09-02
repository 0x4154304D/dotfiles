# macOS Zsh entrypoint.
export DOTFILES_ROOT="${DOTFILES_ROOT:-$HOME/.dotfiles}"

source "$DOTFILES_ROOT/shell/path.sh"
source "$DOTFILES_ROOT/shell/platform/macos.sh"
source "$DOTFILES_ROOT/shell/env.sh"
source "$DOTFILES_ROOT/shell/aliases.sh"
source "$DOTFILES_ROOT/zsh/options.zsh"
source "$DOTFILES_ROOT/zsh/plugins.zsh"
