#!/usr/bin/env bash
set -e

# ~/.claude(永続ボリューム)を vscode ユーザー所有にする
sudo chown -R vscode:vscode /home/vscode/.claude
[ -s /home/vscode/.claude/claude.json ] || echo '{}' > /home/vscode/.claude/claude.json
ln -sf /home/vscode/.claude/claude.json /home/vscode/.claude.json

# npm を 11.10.0 以上へ更新(.npmrc の min-release-age を有効化するため)
npm install -g "npm@^11.10.0"
echo "npm version: $(npm -v)"

# Claude Code をインストール(ネイティブインストーラ)
curl -fsSL https://claude.ai/install.sh | bash

# 既存:Playwright の Chromium 依存をインストール
npx --yes playwright install-deps chromium

