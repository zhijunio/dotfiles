# macOS Dotfiles

使用 mise 管理 Java、Maven、Gradle、Spring Boot CLI、Python、Node.js 和 pnpm；Homebrew 管理其他 macOS 工具，并通过少量 Shell 配置维护开发环境。

## 功能

- 通过 mise 管理多个 Java 版本、Maven、Gradle、Spring Boot CLI、Python、Node.js 和 pnpm
- 通过 mise 管理 Bitwarden CLI、Pi、pipx 和 uv；Homebrew 不再安装 Node.js、Python、uv 或上述 CLI
- 通过 `Brewfile` 安装 Homebrew formula 和 cask
- 通过 bootstrap.sh 管理 Git、Zsh、Maven 配置的 symlink
- 通过 Bitwarden 恢复 SSH 私钥、rclone 配置和 `.env`
- Bitwarden 记录不存在或读取失败时打印警告并继续执行
- 根据 `WORK_NAME` 和 `WORK_EMAIL` 生成 `~/.gitconfig.work`
- 自动安装 Oh My Zsh
- 保持 TablePlus 的 Homebrew 安装状态不参与自动升级

## 前置条件

- macOS
- Xcode Command Line Tools
- Homebrew（用于 Brewfile 中除 Java、Maven、Gradle、Spring Boot CLI 以外的软件）
- bootstrap.sh 通过 mise 官方安装脚本安装 mise；不需要预先安装 mise
- 能访问 Bitwarden，并准备好对应的 Secure Note
- 当前 shell 已设置 `WORK_NAME` 和 `WORK_EMAIL`（如果需要工作 Git 身份）

## 安装

```bash
git clone https://github.com/zhijunio/dotfiles.git ~/github/dotfiles
cd ~/github/dotfiles
./bootstrap.sh
```

bootstrap.sh 会：

1. 安装或使用 Homebrew，并按 Brewfile 安装系统工具和依赖
2. 通过官方安装脚本安装 mise，并按 `dotfiles/mise/config.toml` 安装开发运行时和 CLI
3. 临时使用 Bitwarden CLI 读取配置
4. 尝试恢复 SSH 私钥、rclone 配置和 .env
5. 生成 ~/.gitconfig.work（如果两个工作身份环境变量都存在）
6. 创建 dotfiles symlink，并安装 Oh My Zsh

已有配置不会被无条件覆盖。已有 SSH 私钥会跳过恢复；已有内容不同的 ~/.env 会停止安装。

## Git 身份

默认 Git 身份位于 dotfiles/.gitconfig。

工作目录下的仓库通过条件配置加载：

```bash
[includeIf "gitdir:~/work/"]
path = ~/.gitconfig.work
```

生成工作身份：

```bash
export WORK_NAME="Your Work Name"
export WORK_EMAIL="your.name@company.example"
./bootstrap.sh
```

工作邮箱只写入本机的 ~/.gitconfig.work，不会写入仓库。

## 配置文件

- dotfiles/.zshrc：Zsh、Oh My Zsh、mise、direnv、Starship 和 OrbStack
- dotfiles/.zshenv：PATH、Homebrew 镜像与开发环境变量
- dotfiles/.aliases：常用命令别名
- dotfiles/.functions：Shell 函数
- dotfiles/.gitconfig：Git 默认配置和条件身份配置
- dotfiles/settings.xml：Maven 配置
- dotfiles/mise/config.toml：mise 全局工具版本清单
- Brewfile：Homebrew 软件清单（不含 mise 管理的运行时和 CLI）

## 日常维护

检查缺失的 Homebrew 依赖：

```bash
brew bundle check --file Brewfile --verbose
```

安装缺失依赖，但不升级已有软件：

```bash
brew bundle install --file Brewfile --no-upgrade --verbose
```

查看 mise 管理的工具和当前版本：

```bash
mise ls
mise ls --current
```

Java 默认使用 Oracle GraalVM 25.0.5.0.3；同时安装 Oracle GraalVM 21.0.12.1.1、Oracle GraalVM 17.0.12、Temurin 27 和 Zulu 8。没有 GraalVM 27，所以 27 使用 Temurin。Maven 固定为 3.10.0，Gradle 使用最新版本，Spring Boot CLI 固定为 4.1.0，Python 为 3.13.16，uv 为 0.13.7，Node.js 为 26.9.0，pnpm 为 12.17.0。pnpm 走 npm 发行包，因为本机解包 aqua 发布包会失败。mise 还管理 pipx、Bitwarden CLI 和 Pi。当前 shell 可用 `j8`、`j17`、`j21`、`j25`、`j27` 临时切换 Java。项目可以在自己的 `mise.toml` 中覆盖运行时版本。调整全局版本请编辑 `dotfiles/mise/config.toml`，然后运行 `mise install`。Spring Boot CLI 通过固定提交的社区 asdf 插件安装。

Python 项目与工具优先用 **uv**（`uv venv`、`uv add`、`uv run`）；需要隔离的全局 CLI 仍可用 pipx。

更新配置后重新应用：

```bash
./bootstrap.sh
```
## 验证

```bash
bash -n bootstrap.sh
git diff --check
mise ls --current
brew bundle check --file Brewfile --verbose
```

## macOS 系统设置

需要应用 macOS 系统偏好设置时，单独执行：

```bash
./setup_macos.sh
```

该脚本会修改主机名、时区、键盘重复速度、Dock 和 Finder 设置。
