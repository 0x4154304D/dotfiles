export DOTFILES_ROOT="${DOTFILES_ROOT:-$HOME/.dotfiles}"

source "$DOTFILES_ROOT/zsh/env.zsh"
source "$DOTFILES_ROOT/zsh/options.zsh"
source "$DOTFILES_ROOT/zsh/aliases.zsh"
source "$DOTFILES_ROOT/zsh/plugins.zsh"

# Machine-specific paths, mirrors, and credentials belong in this ignored file.
[[ -r "$DOTFILES_ROOT/zsh/local.zsh" ]] && source "$DOTFILES_ROOT/zsh/local.zsh"
