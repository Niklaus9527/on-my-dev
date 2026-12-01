#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> 1. 恢复 ~/.zshrc 与 ~/.config/starship.toml"
mkdir -p "$HOME/.config"
[ -f "$HOME/.zshrc" ] && cp "$HOME/.zshrc" "$HOME/.zshrc.bak.$(date +%Y%m%d%H%M%S)"
cp "$SCRIPT_DIR/shell/zshrc" "$HOME/.zshrc"
cp "$SCRIPT_DIR/shell/starship.toml" "$HOME/.config/starship.toml"

echo "==> 2. 检查并安装 Oh My Zsh 及插件（如未安装）"
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi
if [ ! -d "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions" ]; then
  git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions.git "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions"
fi
if [ ! -d "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting" ]; then
  git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting"
fi

echo "==> 3. 检查并安装 iTerm2 Shell Integration"
if [ ! -f "$HOME/.iterm2_shell_integration.zsh" ]; then
  curl -fsSL https://iterm2.com/shell_integration/zsh -o "$HOME/.iterm2_shell_integration.zsh"
fi

echo "==> 4. 检查依赖工具（通过 Homebrew 安装）"
if command -v brew >/dev/null 2>&1; then
  for pkg in starship fzf fastfetch; do
    if ! command -v "$pkg" >/dev/null 2>&1; then
      echo "    安装 $pkg ..."
      brew install "$pkg"
    fi
  done
  if ! ls "$HOME/Library/Fonts/"JetBrainsMonoNerdFont-*.ttf >/dev/null 2>&1; then
    echo "    安装 JetBrainsMono Nerd Font ..."
    brew install --cask font-jetbrains-mono-nerd-font
  fi
else
  echo "    [提示] 未检测到 Homebrew，请先安装 Homebrew 后执行："
  echo "    brew install starship fzf fastfetch && brew install --cask font-jetbrains-mono-nerd-font"
fi

echo "==> 5. 导入 iTerm2 偏好设置"
if pgrep -x iTerm2 >/dev/null 2>&1; then
  echo "    检测到 iTerm2 正在运行，请先按 Cmd+Q 完全退出 iTerm2，再在系统自带终端运行："
  echo "    defaults import com.googlecode.iterm2 \"$SCRIPT_DIR/iterm2/com.googlecode.iterm2.plist\""
else
  defaults import com.googlecode.iterm2 "$SCRIPT_DIR/iterm2/com.googlecode.iterm2.plist"
  echo "    iTerm2 配置导入完成！"
fi

echo "==> 全部完成！重新打开 iTerm2 即可生效。"
