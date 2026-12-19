---
name: communication-init
description: Use when installing or refreshing personal user-level communication and GitHub rules across agent instruction files.
license: MIT
metadata:
  version: "0.1.0"
---

# Install user-level communication rules

This meta-skill runs once against a user's home directory. It installs the canonical personal rules below into user-level agent-instruction files.

## Invariants

- Work in user-level configuration only. Never edit repository-local instruction files unless explicitly asked.
- Existing user content outside the canonical rules is authoritative. Preserve unrelated sections and rules.
- The canonical rules are the desired state for the behaviors they name. Add missing rules and replace older wording of the same rule; do not duplicate a rule.
- Do not remove extra user rules merely because they are absent from the canonical block.
- If an extra user rule directly conflicts with a canonical rule, stop and ask how to reconcile it.
- Substitute the target agent's display name for `{{AGENT_DISPLAY_NAME}}`, even when a different agent is performing the installation.
- Do not write secrets or credentials.

## Targets

Unless the user limits scope, install or refresh every target in this table.

| Agent | User-level instruction file | Display name |
| --- | --- | --- |
| OpenCode | `${XDG_CONFIG_HOME:-$HOME/.config}/opencode/AGENTS.md` | `OpenCode` |
| Devin | `${XDG_CONFIG_HOME:-$HOME/.config}/devin/AGENTS.md` | `Devin` |
| Codex | `$HOME/.codex/AGENTS.md` | `Codex` |
| Claude Code | `$HOME/.claude/CLAUDE.md` | `Claude Code` |

When the user names another agent, use that agent's documented user-level instruction file. If no such file exists, report that the agent is unsupported instead of writing repository-local instructions.

## Canonical rules

```markdown
## GitHub

- GitHub操作は `gh` を使う。
- 画像・動画は `gh issue comment` / `gh pr comment` の `--attach <file>` で添付できる
- 長いレポートやHTMLはコメントに貼らずartifactとして投稿する。PRは `gh pr-artifact publish <PR番号> <file.md|file.html>`（拡張 `github/gh-pr-artifact`。同名なら更新、Markdownは `--attach <画像>` 可）、issueは `gh issue artifact create <issue番号> <file>`
- GitHubに文章（issue/PRの本文、コメント、レビュー）を投稿・編集するときは先頭に "🤖 {{AGENT_DISPLAY_NAME}}\n\n" を付ける
- 文章中の絶対パスやユーザー名を含めた個人情報やcredentialsにつながる情報はマスクすること。(e.g. ~や$HOME表記の利用など)
- すべてのGitHubリポジトリはghqコマンドでcloneしてきて `~/ghq/github.com` 以下に存在する。なければ取得する。

## コミュニケーション

- ユーザーとの対話は日本語で行う。commit messageは英語で行う。
- `docs/**/ja/**/*.md` を記述する際は日本語で行う
- `docs/**/*.md` のうち `docs/**/ja/**/*.md` に該当しないファイルを記述する際は英語で行う
```

## Procedure

### 1. Resolve the target files

Expand `$HOME` and `$XDG_CONFIG_HOME` for the user being configured, not for a temporary execution sandbox. Resolve each target before writing. If a target is a symlink, update its destination in place; do not replace the symlink with a regular file.

### 2. Merge each file

Create the parent directory when needed. If the file is absent, create it with the canonical rules.

If the file exists:

- Preserve content outside `## GitHub` and `## コミュニケーション` unchanged.
- Within those sections, treat bullets describing the same behavior as the same rule even when their wording differs.
- Replace older variants of canonical rules with the canonical wording.
- Add canonical rules that are absent.
- Keep extra user rules in their original relative order.
- Do not create a second `## GitHub` or `## コミュニケーション` heading.

### 3. Validate and report

For every target file, verify that:

- both headings exist exactly once;
- `{{AGENT_DISPLAY_NAME}}` does not remain;
- the identity rule uses the target's display name;
- no canonical bullet is duplicated.

Report created, updated, unchanged, skipped, and conflicting paths separately.
