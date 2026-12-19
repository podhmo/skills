#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$TMP/docs/ja" "$TMP/skills" "$TMP/.agents/skills" "$TMP/tools"
cp -R "$ROOT/skills/todo-md" "$TMP/skills/todo-md"
ln -s ../../skills/todo-md "$TMP/.agents/skills/todo-md"
ln -s ../skills/todo-md/scripts/todo-gc "$TMP/tools/todo-gc"
cp "$TMP/skills/todo-md/assets/TODO.template.md" "$TMP/TODO.md"
cp "$TMP/skills/todo-md/assets/TODO-archive.template.md" "$TMP/TODO-archive.md"
cp "$TMP/skills/todo-md/assets/open-questions.template.md" "$TMP/docs/ja/open-questions.md"
cp "$TMP/skills/todo-md/assets/open-questions-archive.template.md" "$TMP/docs/ja/open-questions-archive.md"
sed \
  -e 's|@OPENQ@|docs/ja/open-questions.md|' \
  -e 's|@OPENQ_ARCHIVE@|docs/ja/open-questions-archive.md|' \
  "$ROOT/skills/todo-md-init/assets/Makefile.snippet" > "$TMP/Makefile"
{
  echo '# AGENTS.md'
  echo
  cat "$ROOT/skills/todo-md-init/assets/AGENTS.snippet.md"
} > "$TMP/AGENTS.md"

cd "$TMP"

test -d skills/todo-md
test -L tools/todo-gc
test "$(readlink tools/todo-gc)" = ../skills/todo-md/scripts/todo-gc
test -L .agents/skills/todo-md
test "$(readlink .agents/skills/todo-md)" = ../../skills/todo-md
test -f .agents/skills/todo-md/references/open-questions.md
test -f .agents/skills/todo-md/references/sketch-reports.md
test ! -e .agents/skills/open-questions
test ! -e .agents/skills/sketch-docs
test ! -e docs/sketch
test ! -e docs/sketch/ja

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

(cd tools/todo-gc && go test ./...)
assert_no_diff make todo-gc
assert_no_diff make openq-gc

python3 - <<'PY'
from pathlib import Path
p = Path('TODO.md')
p.write_text(p.read_text().replace(
    '## To Be Implemented\n',
    '## To Be Implemented\n\n- [x] **smoke-task**: scaffold validation task.\n',
))
p = Path('docs/ja/open-questions.md')
p.write_text(p.read_text().replace(
    '## Open questions\n',
    '## Open questions\n\n- [x] **smoke-question**: **決着:** use the scaffolded workflow; implementation work moved to TODO.md.\n',
))
PY

make todo-gc >/dev/null 2>&1
make openq-gc >/dev/null 2>&1

if grep -q smoke-task TODO.md; then
  echo 'smoke task remained in TODO.md' >&2
  exit 1
fi
if grep -q smoke-question docs/ja/open-questions.md; then
  echo 'smoke question remained in open-questions.md' >&2
  exit 1
fi
grep -q -- '- \[x\] \*\*smoke-task\*\*: scaffold validation task\.' TODO-archive.md
grep -q -- '- \[x\] \*\*smoke-question\*\*: \*\*決着:\*\* use the scaffolded workflow' docs/ja/open-questions-archive.md

assert_no_diff make todo-gc
assert_no_diff make openq-gc

echo 'smoke test passed'
