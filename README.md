# Dotfiles [![Build Status](https://github.com/0x4154304D/dotfiles/actions/workflows/ci.yml/badge.svg)](https://github.com/0x4154304D/dotfiles/actions/workflows/ci.yml)

面向 macOS 的终端与开发环境配置。Zsh、Neovim、tmux 和多数 CLI 配置也可用于 Linux；依赖安装目前使用 Homebrew。

## 包含内容

- Zsh + Zim
- Neovim + lazy.nvim
- tmux、Alacritty、Yazi、Fastfetch
- Conda、Cargo、npm、pip 与 clang-format 镜像/格式配置

## 安装

```sh
git clone https://github.com/0x4154304D/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./bootstrap.sh
```

`bootstrap.sh` 只创建缺失的符号链接；如果目标已经存在且不是同一个文件，它会跳过而不会覆盖。

可选安装：

```sh
./bootstrap.sh --brew   # 安装 Brewfile 中的工具
./bootstrap.sh --zim    # 安装固定版本并校验过的 zimfw 与 Zim 模块
./bootstrap.sh --all    # 执行以上全部步骤
```

## 本机配置

共享配置不保存磁盘卷名、公司路径、私有镜像或凭据。需要本机覆盖时：

```sh
cp zsh/local.zsh.example zsh/local.zsh
```

`zsh/local.zsh` 已被 Git 忽略，并在共享 Zsh 配置之后加载。

## 维护

```sh
brew bundle check --file Brewfile
zimfw check
ya pkg upgrade
nvim --headless '+Lazy! check' +qa
```

基础静态检查：

```sh
zsh -n zsh/*.zsh zsh/.zshrc
shellcheck bootstrap.sh iterm2/*.sh
stylua --check nvim yazi/init.lua
git diff --check
```

## License

Copyright (c) 0x4154304D. Released under the GPL License. See [LICENSE](./LICENSE) for details.
