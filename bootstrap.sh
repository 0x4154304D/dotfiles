#!/bin/sh

set -eu

repo_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)
target_home=${DOTFILES_TARGET_HOME:-$HOME}
install_brew=false
install_zim=false

usage() {
  cat <<'EOF'
Usage: ./bootstrap.sh [--brew] [--zim] [--all]

Creates missing dotfile symlinks without overwriting existing files.
  --brew  Install packages from Brewfile.
  --zim   Install pinned zimfw and the modules in zsh/zimrc.
  --all   Run links, Brew bundle, and Zim setup.
EOF
}

for arg in "$@"; do
  case "$arg" in
    --brew) install_brew=true ;;
    --zim) install_zim=true ;;
    --all)
      install_brew=true
      install_zim=true
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *)
      printf 'Unknown option: %s\n' "$arg" >&2
      usage >&2
      exit 2
      ;;
  esac
done

link_one() {
  source_path=$1
  target_path=$2

  if [ -e "$target_path" ] || [ -L "$target_path" ]; then
    if [ -e "$target_path" ] && [ "$source_path" -ef "$target_path" ]; then
      printf 'ok    %s\n' "$target_path"
    else
      printf 'skip  %s (already exists)\n' "$target_path" >&2
    fi
    return
  fi

  mkdir -p "$(dirname -- "$target_path")"
  ln -s "$source_path" "$target_path"
  printf 'link  %s -> %s\n' "$target_path" "$source_path"
}

link_one "$repo_dir/zsh/.zshrc" "$target_home/.zshrc"
link_one "$repo_dir/zsh/zimrc" "$target_home/.zimrc"
link_one "$repo_dir/tmux/.tmux.conf" "$target_home/.tmux.conf"
link_one "$repo_dir/nvim" "$target_home/.config/nvim"
link_one "$repo_dir/yazi" "$target_home/.config/yazi"
link_one "$repo_dir/fastfetch" "$target_home/.config/fastfetch"
link_one "$repo_dir/alacritty" "$target_home/.config/alacritty"
link_one "$repo_dir/conda/condarc" "$target_home/.condarc"
link_one "$repo_dir/node/npmrc" "$target_home/.npmrc"
link_one "$repo_dir/pip/pip.conf" "$target_home/.config/pip/pip.conf"
link_one "$repo_dir/.cargo/config" "$target_home/.cargo/config.toml"
link_one "$repo_dir/clangd/.clang-format" "$target_home/.clang-format"

if [ "$install_brew" = true ]; then
  if ! command -v brew >/dev/null 2>&1; then
    printf 'brew is required for --brew\n' >&2
    exit 1
  fi
  brew bundle --file "$repo_dir/Brewfile"
fi

if [ "$install_zim" = true ]; then
  zim_home=${ZIM_HOME:-"$target_home/.zim"}
  zim_script="$zim_home/zimfw.zsh"
  zim_url='https://github.com/zimfw/zimfw/releases/download/v1.20.0/zimfw.zsh'
  zim_sha256='f9362a5c5a1cfd9b54e45b9dbb651986908f838bc68cb487dec33a0c79069f84'

  mkdir -p "$zim_home"
  if [ ! -f "$zim_script" ]; then
    if ! command -v curl >/dev/null 2>&1; then
      printf 'curl is required for --zim\n' >&2
      exit 1
    fi

    zim_tmp=$(mktemp "${TMPDIR:-/tmp}/zimfw.XXXXXX")
    trap 'rm -f "$zim_tmp"' EXIT HUP INT TERM
    curl -fsSL -o "$zim_tmp" "$zim_url"

    if command -v shasum >/dev/null 2>&1; then
      zim_actual_sha256=$(shasum -a 256 "$zim_tmp" | awk '{ print $1 }')
    elif command -v sha256sum >/dev/null 2>&1; then
      zim_actual_sha256=$(sha256sum "$zim_tmp" | awk '{ print $1 }')
    else
      printf 'shasum or sha256sum is required to verify zimfw\n' >&2
      exit 1
    fi

    if [ "$zim_actual_sha256" != "$zim_sha256" ]; then
      printf 'zimfw checksum mismatch\n' >&2
      exit 1
    fi

    mv "$zim_tmp" "$zim_script"
    trap - EXIT HUP INT TERM
    printf 'install  zimfw 1.20.0\n'
  fi

  ZIM_HOME="$zim_home" ZIM_CONFIG_FILE="$repo_dir/zsh/zimrc" \
    zsh -c 'source "$ZIM_HOME/zimfw.zsh" install'
fi
