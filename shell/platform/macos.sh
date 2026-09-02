# macOS-specific environment.

# Homebrew mirrors.
export HOMEBREW_BREW_GIT_REMOTE="https://mirrors.ustc.edu.cn/brew.git"
export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.ustc.edu.cn/homebrew-bottles"
export HOMEBREW_API_DOMAIN="https://mirrors.ustc.edu.cn/homebrew-bottles/api"

path_prepend /opt/homebrew/sbin
path_prepend /opt/homebrew/bin
path_append /opt/homebrew/opt/llvm/bin

[ -d /Volumes/GLOWAY/lima/config ] && export LIMA_HOME=/Volumes/GLOWAY/lima/config
[ -d /Volumes/GLOWAY/vagrant_boxes ] && export VAGRANT_HOME=/Volumes/GLOWAY/vagrant_boxes

# OrbStack is macOS-only.
[ -r "$HOME/.orbstack/shell/init.zsh" ] && . "$HOME/.orbstack/shell/init.zsh"

path_finalize
