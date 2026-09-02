#!/bin/sh
set -eu

DOTFILES_ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
TIMESTAMP=$(date +%Y%m%d%H%M%S)

backup_and_link() {
  source_path=$1
  target_path=$2

  if [ -L "$target_path" ]; then
    ln -sfn "$source_path" "$target_path"
    return
  fi

  if [ -e "$target_path" ]; then
    backup_path="$target_path.bak.$TIMESTAMP"
    printf 'Backing up %s -> %s\n' "$target_path" "$backup_path"
    mv "$target_path" "$backup_path"
  fi

  ln -s "$source_path" "$target_path"
  printf 'Linked %s -> %s\n' "$target_path" "$source_path"
}

platform=${1:-}
if [ -z "$platform" ]; then
  case $(uname -s) in
    Darwin) platform=macos ;;
    Linux)
      if [ -r /etc/os-release ]; then
        # shellcheck disable=SC1091
        . /etc/os-release
      fi
      case ${ID:-linux} in
        almalinux|rhel|centos|rocky) platform=almalinux ;;
        *) platform=almalinux ;;
      esac
      ;;
    *)
      printf 'Unsupported operating system: %s\n' "$(uname -s)" >&2
      exit 1
      ;;
  esac
fi

case $platform in
  macos)
    backup_and_link "$DOTFILES_ROOT/zsh/.zshrc" "$HOME/.zshrc"
    printf 'macOS/Zsh shell configuration installed.\n'
    ;;
  almalinux)
    backup_and_link "$DOTFILES_ROOT/bash/.bashrc" "$HOME/.bashrc"
    backup_and_link "$DOTFILES_ROOT/bash/.bash_profile" "$HOME/.bash_profile"
    printf 'AlmaLinux/Bash shell configuration installed.\n'
    ;;
  *)
    printf 'Usage: %s [macos|almalinux]\n' "$0" >&2
    exit 2
    ;;
esac
