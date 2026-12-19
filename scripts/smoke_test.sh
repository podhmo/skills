#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$TMP/skills" "$TMP/.agents/skills"
cp -R "$ROOT/skills/todo-md" "$TMP/skills/todo-md"
ln -s ../../skills/todo-md "$TMP/.agents/skills/todo-md"

cd "$TMP"


assert_no_diff() {
  local before after
  before=$(find . -type f -not -path './.git/*' -print0 | sort -z | xargs -0 sha256sum | sha256sum)
  "$@" >/dev/null 2>&1
  after=$(find . -type f -not -path './.git/*' -print0 | sort -z | xargs -0 sha256sum | sha256sum)
  if [[ "$before" != "$after" ]]; then
    echo "expected no file changes from: $*" >&2
    exit 1
  fi
}

cat > TODO.md <<'MD'
# TODO

## To Be Implemented

- [x] **smoke-task**: scaffold validation task.
- [ ] **open-task**: remains open.
MD

go run ./.agents/skills/todo-md/scripts/todo-gc/main.go -w >/dev/null 2>&1

if grep -q smoke-task TODO.md; then
  echo 'smoke task remained in TODO.md' >&2
  exit 1
fi
grep -q open-task TODO.md
grep -q -- '- \[x\] \*\*smoke-task\*\*: scaffold validation task\.' TODO-archive.md

assert_no_diff go run ./.agents/skills/todo-md/scripts/todo-gc/main.go -w

mkdir -p docs/ja
cat > docs/ja/open-questions.md <<'MD'
# Open questions

## Open questions

- [x] **smoke-question**: **決着:** use the scaffolded workflow; implementation work moved to TODO.md.
MD

go run ./.agents/skills/todo-md/scripts/todo-gc/main.go -w \
  -input docs/ja/open-questions.md \
  -archive docs/ja/open-questions-archive.md >/dev/null 2>&1

if grep -q smoke-question docs/ja/open-questions.md; then
  echo 'smoke question remained in open-questions.md' >&2
  exit 1
fi
grep -q -- '- \[x\] \*\*smoke-question\*\*: \*\*決着:\*\* use the scaffolded workflow' docs/ja/open-questions-archive.md

assert_no_diff go run ./.agents/skills/todo-md/scripts/todo-gc/main.go -w -input docs/ja/open-questions.md -archive docs/ja/open-questions-archive.md

echo 'smoke test passed'
