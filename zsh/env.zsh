# Compatibility wrapper. New entrypoints source shell/env.sh directly.
: "${DOTFILES_ROOT:=$HOME/.dotfiles}"
source "$DOTFILES_ROOT/shell/path.sh"
source "$DOTFILES_ROOT/shell/platform/macos.sh"
source "$DOTFILES_ROOT/shell/env.sh"
