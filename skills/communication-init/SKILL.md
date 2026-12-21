---
name: communication-init
description: Use at session initialization as user-level AGENTS.md defaults.
license: MIT
metadata:
  version: "0.1.0"
---

# Communication initialization

## GitHub

- GitHub操作は `gh` を使う。
- 画像・動画は `gh issue comment` / `gh pr comment` の `--attach <file>` で添付できる
- 長いレポートやHTMLはコメントに貼らずartifactとして投稿する。PRは `gh pr-artifact publish <PR番号> <file.md|file.html>`（拡張 `github/gh-pr-artifact`。同名なら更新、Markdownは `--attach <画像>` 可）、issueは `gh issue artifact create <issue番号> <file>`
- GitHubに文章（issue/PRの本文、コメント、レビュー）を投稿・編集するときは先頭に "🤖 <自分のエージェント表示名>\n\n" を付ける
- 文章中の絶対パスやユーザー名を含めた個人情報やcredentialsにつながる情報はマスクすること。(e.g. ~や$HOME表記の利用など)
- すべてのGitHubリポジトリはghqコマンドでcloneしてきて `~/ghq/github.com` 以下に存在する。なければ取得する。

## ブラウザ確認

- 実ブラウザでの確認用に persistent profile を使うときは `/tmp/web-browser` を使う。存在しなければ `install -d -m 700 /tmp/web-browser` で作成する。
- 既存の `/tmp/web-browser` は、シンボリックリンクではなく、所有者が自分で、他者から書き込めないことを確認してから再利用する。確認できない場合は固定パスを使わず、一時 profile または isolated profile に切り替える。

## コミュニケーション

- ユーザーとの対話は日本語で行う。commit messageは英語で行う。
- `docs/**/ja/**/*.md` を記述する際は日本語で行う
- `docs/**/*.md` のうち `docs/**/ja/**/*.md` に該当しないファイルを記述する際は英語で行う
