# AlmaLinux Bash entrypoint.

case $- in
  *i*) ;;
  *) return ;;
esac

export DOTFILES_ROOT="${DOTFILES_ROOT:-$HOME/.dotfiles}"

. "$DOTFILES_ROOT/shell/path.sh"
. "$DOTFILES_ROOT/shell/platform/almalinux.sh"
. "$DOTFILES_ROOT/shell/env.sh"
. "$DOTFILES_ROOT/shell/aliases.sh"
. "$DOTFILES_ROOT/bash/options.bash"
