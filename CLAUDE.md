# プロジェクトガイド(Claude Code 向け)

## npm / 依存パッケージの取り扱い(重要)

このプロジェクトは `.npmrc` で以下のサプライチェーン対策を有効にしています。

- `ignore-scripts=true` … インストール時スクリプト(preinstall/postinstall)を実行しない
- `min-release-age=7` … 公開から7日未満のパッケージは入れない
- `save-exact=true` … 依存は厳密なバージョンで固定
- `audit-level=moderate`

そのため、依存をインストールしたら以下を必ず実行してください。

- prisma を使う場合、`npm install` の後に **`npx prisma generate`** を実行する
- esbuild / sharp など、ビルドが必要なネイティブ依存は **`npm rebuild <パッケージ名>`** を実行する
- 依存の再現性が必要な場面では `npm install` ではなく **`npm ci`** を使う
