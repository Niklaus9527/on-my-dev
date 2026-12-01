# on-my-dev

macOS (Apple Silicon) 个人开发环境与终端装机配置仓库。

## 目录结构

```text
on-my-dev/
├── README.md                          # 说明文档
├── restore.sh                         # 一键恢复 / 新机初始化脚本
├── iterm2/
│   └── com.googlecode.iterm2.plist    # iTerm2 完整偏好配置（已脱敏 XML）
└── shell/
    ├── zshrc                          # Zsh 配置（Oh My Zsh / 插件 / fzf / Starship / fastfetch / NVM）
    └── starship.toml                  # 极简单行 Dracula 命令行提示符配置
```

## 包含配置一览

### 1. 终端与主题（iTerm2）
- **配色方案**：**Dracula** 纯深色主题（`Color Presets` 内置保留了 `Dracula` 与 `Catppuccin Mocha`），锁定深色不随系统浅色模式切换
- **字体**：**JetBrainsMono Nerd Font**（`JetBrainsMonoNF-Regular 14pt`），开启连字（Ligatures）与抗锯齿
- **窗口与交互**：`Minimal` 极简顶栏、`120 × 36` 默认尺寸、竖线光标、分屏自动调暗非当前窗格、静音提示音、无限回滚历史、新建标签/分屏自动沿用当前目录、`Natural Text Editing` 快捷键
- **底部 Status Bar**：位于底部，开启 `Auto-Rainbow (Light Colors)` 彩色图标，依次显示 `User Name` → `Clock` → `Current Directory` → `git state` → `Job Name` → `Battery Level` → `Memory Utilization`

### 2. Shell 与命令行工具
- **Oh My Zsh** + `git` / `zsh-autosuggestions` / `zsh-syntax-highlighting`（Dracula 配色）
- **Starship**：极简单行提示符 `➜ ~/path ( branch)`（Dracula 配色）
- **fzf**：`Ctrl+R` 模糊搜历史 / `Ctrl+T` 搜文件（Dracula 配色）
- **fastfetch**：`alias neofetch="fastfetch -c neofetch"`，仅在交互式 iTerm2 启动时自动展示系统信息
- **iTerm2 Shell Integration** + **Homebrew** + **NVM** + 备用终端代理开关 `proxy_on` / `proxy_off`

## 新机一键恢复

1. 安装基础环境（如尚未安装）：
   ```bash
   # 安装 Homebrew
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

   # 安装 iTerm2
   brew install --cask iterm2
   ```
2. 克隆本仓库并执行恢复脚本（建议先完全退出 iTerm2，在系统自带终端运行）：
   ```bash
   git clone git@github.com:Niklaus9527/on-my-dev.git
   cd on-my-dev
   chmod +x restore.sh
   ./restore.sh
   ```
3. 重新打开 **iTerm2** 即可生效。

## 可选：iTerm2 实时同步配置

打开 iTerm2：`Settings → General → Settings` → 勾选 **Load settings from a custom folder or URL**，选择本仓库的 `iterm2/` 目录即可实现双向同步。
