# fish-pecho

[English](#english) | [中文](#中文)

---

## English

### Overview

fish-pecho is a fish shell plugin that allows you to define commands to run automatically when you enter specific directories. It's like having a personal assistant that remembers what you want to do in each project directory.

### Features

- **Directory-specific commands**: Define commands that run when entering specific directories
- **Interactive selection**: Choose from multiple commands using an interactive menu
- **Multiple commands per directory**: Add as many commands as you need for each directory
- **Persistent configuration**: Commands are saved to a config file and persist across sessions
- **Chain execution**: Execute multiple commands in sequence without leaving the directory

### Requirements

- [fish shell](https://fishshell.com/) version 3.0+
- [fzf](https://github.com/junegunn/fzf) (for interactive selection)

Install fzf on macOS:
```bash
brew install fzf
```

Install fzf on Linux:
```bash
# Debian/Ubuntu
apt-get install fzf

# Arch Linux
pacman -S fzf

# Fedora
dnf install fzf
```

### Installation

#### Using Fisher (Recommended)

```bash
fisher install PoliZyh/fish-pecho
```

#### Manual Installation

```bash
# Clone or download this repository
git clone https://github.com/PoliZyh/fish-pecho.git ~/.config/fish/plugins/fish-pecho
```

Or symlink manually:

```bash
# Link configuration
ln -sf /path/to/fish-pecho/conf.d/fish-pecho.fish ~/.config/fish/conf.d/

# Link functions
ln -sf /path/to/fish-pecho/functions/*.fish ~/.config/fish/functions/

# Link completions
ln -sf /path/to/fish-pecho/completions/*.fish ~/.config/fish/completions/
```

### Usage

#### Add a command for a directory

```fish
pecho add <directory> <command> <description>
```

Example:
```fish
pecho add ~/projects/myapp 'git checkout main' 'Switch to main branch'
pecho add ~/projects/myapp 'npm install' 'Install dependencies'
pecho add ~/projects/myapp 'git fetch origin' 'Fetch updates'
```

#### List all configured directories

```fish
pecho list
```

Output:
```
Configured directories:

  /Users/you/projects/myapp
    -> Switch to main branch: git checkout main
    -> Install dependencies: npm install
    -> Fetch updates: git fetch origin
```

#### Remove a directory configuration

```fish
pecho remove <directory>
```

Example:
```fish
pecho remove ~/projects/myapp
```

#### Edit configuration manually

```fish
pecho edit
```

Opens the configuration file in your $EDITOR.

#### Manual trigger

```fish
pecho
```

Shows the interactive menu for the current directory.

#### Show help

```fish
pecho help
```

### How it works

1. When you add a command with `pecho add`, it saves the configuration to `~/.config/fish/pecho/config.fish`
2. When you change directory (cd), the plugin checks if the new directory has any configured commands
3. If commands exist, an interactive menu appears allowing you to select which command to run
4. After executing a command, the menu reappears for additional commands until you choose to exit

### Configuration File

The configuration is stored at: `~/.config/fish/pecho/config.fish`

You can also edit it manually:
```fish
pecho edit
```

### Uninstallation

```bash
# If installed via fisher
fisher remove PoliZyh/fish-pecho

# If installed manually, remove the files
rm ~/.config/fish/conf.d/fish-pecho.fish
rm ~/.config/fish/functions/pecho.fish
rm ~/.config/fish/functions/fish_pecho*.fish
rm ~/.config/fish/completions/fish-pecho.fish
```

### License

MIT

---

## 中文

### 概述

fish-pecho 是一个 fish shell 插件，允许你定义在进入特定目录时自动运行的命令。它就像一个个人助理，记住你在每个项目目录中想要做什么。

### 功能特点

- **目录特定命令**: 定义进入特定目录时运行的命令
- **交互式选择**: 使用交互式菜单从多个命令中选择
- **每个目录多个命令**: 每个目录可以添加任意数量的命令
- **配置持久化**: 命令保存到配置文件，跨会话持久化
- **链式执行**: 连续执行多个命令，无需离开目录

### 依赖要求

- [fish shell](https://fishshell.com/) 3.0+
- [fzf](https://github.com/junegunn/fzf) (用于交互式选择)

在 macOS 上安装 fzf:
```bash
brew install fzf
```

在 Linux 上安装 fzf:
```bash
# Debian/Ubuntu
apt-get install fzf

# Arch Linux
pacman -S fzf

# Fedora
dnf install fzf
```

### 安装

#### 使用 Fisher（推荐）

```bash
fisher install PoliZyh/fish-pecho
```

#### 手动安装

```bash
# 克隆或下载此仓库
git clone https://github.com/PoliZyh/fish-pecho.git ~/.config/fish/plugins/fish-pecho
```

或者手动创建符号链接：

```bash
# 链接配置
ln -sf /path/to/fish-pecho/conf.d/fish-pecho.fish ~/.config/fish/conf.d/

# 链接函数
ln -sf /path/to/fish-pecho/functions/*.fish ~/.config/fish/functions/

# 链接补全
ln -sf /path/to/fish-pecho/completions/*.fish ~/.config/fish/completions/
```

### 使用方法

#### 为目录添加命令

```fish
pecho add <目录> <命令> <描述>
```

示例：
```fish
pecho add ~/projects/myapp 'git checkout main' '切换到 main 分支'
pecho add ~/projects/myapp 'npm install' '安装依赖'
pecho add ~/projects/myapp 'git fetch origin' '拉取更新'
```

#### 列出所有配置的目录

```fish
pecho list
```

输出：
```
Configured directories:

  /Users/you/projects/myapp
    -> 切换到 main 分支: git checkout main
    -> 安装依赖: npm install
    -> 拉取更新: git fetch origin
```

#### 删除目录配置

```fish
pecho remove <目录>
```

示例：
```fish
pecho remove ~/projects/myapp
```

#### 手动编辑配置

```fish
pecho edit
```

在 $EDITOR 中打开配置文件。

#### 手动触发

```fish
pecho
```

显示当前目录的交互式菜单。

#### 显示帮助

```fish
pecho help
```

### 工作原理

1. 当你使用 `pecho add` 添加命令时，配置会保存到 `~/.config/fish/pecho/config.fish`
2. 当你切换目录 (cd) 时，插件会检查新目录是否有已配置的命令
3. 如果存在命令，会显示交互式菜单让你选择要运行的命令
4. 执行命令后，菜单会重新出现，你可以继续选择其他命令，直到选择退出

### 配置文件

配置存储在：`~/.config/fish/pecho/config.fish`

你也可以手动编辑：
```fish
pecho edit
```

### 卸载

```bash
# 如果通过 fisher 安装
fisher remove PoliZyh/fish-pecho

# 如果手动安装，删除文件
rm ~/.config/fish/conf.d/fish-pecho.fish
rm ~/.config/fish/functions/pecho.fish
rm ~/.config/fish/functions/fish_pecho*.fish
rm ~/.config/fish/completions/fish-pecho.fish
```

### 许可证

MIT
