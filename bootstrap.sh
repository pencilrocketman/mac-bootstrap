#!/usr/bin/env bash
set -euo pipefail

DOTFILES_REPO="pencilrocketman/mydotfiles"
DOTFILES_DIR="$HOME/develop/src/github.com/pencilrocketman/mydotfiles"

# Xcode Command Line Tools（git などに必要）
if ! xcode-select -p >/dev/null 2>&1; then
  echo "Xcode Command Line Tools not found, installing..."
  xcode-select --install
  echo "インストーラーのダイアログでインストールを完了させてください。完了を待機します..."
  until xcode-select -p >/dev/null 2>&1; do
    sleep 5
  done
fi

# Homebrew
if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew not found, installing..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# GitHub CLI
if ! command -v gh >/dev/null 2>&1; then
  echo "GitHub CLI not found, installing..."
  brew install gh
fi

# GitHub 認証（未認証の場合のみ）
if ! gh auth status >/dev/null 2>&1; then
  echo "GitHub にログインします。表示されるワンタイムコードとURLを、ログイン済みのスマートフォン等のGitHubアプリ／ブラウザで入力・承認してください。"
  gh auth login --hostname github.com --git-protocol https --web
fi

# 本体の dotfiles リポジトリ（private）を取得して以降の処理を引き継ぐ
if [ ! -d "$DOTFILES_DIR" ]; then
  echo "mydotfiles をクローンします..."
  gh repo clone "$DOTFILES_REPO" "$DOTFILES_DIR"
fi

cd "$DOTFILES_DIR"
exec ./install.sh
