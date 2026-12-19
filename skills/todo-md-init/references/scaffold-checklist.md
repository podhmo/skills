# Scaffold acceptance checklist

A successful adoption has these properties:

## Files

- `TODO.md` exists at the repository root and contains no fake active tasks.
- `TODO-archive.md` exists at the repository root and contains only its explanatory header.
- Exactly one open-questions pair exists, either under `docs/` or `docs/ja/`.
- `skills/todo-md/` is the canonical vendored skill copy, and `.agents/skills/todo-md` is a relative symlink to it unless the repository deliberately uses another runtime skill location or a reported no-symlink fallback.
- `todo-md-init` was not copied into the target repository.
- `tools/todo-gc` is a relative symlink to the Go GC tool inside `skills/todo-md` unless a reported no-symlink fallback copied it.
- Scaffolding did not create an empty `docs/sketch/` or `docs/sketch/ja/` tree; reports are created only for real investigations.

## Commands

- `cd tools/todo-gc && go test ./...` passes.
- `make todo-gc` is idempotent.
- `make openq-gc` is idempotent.
- Running either make target twice produces no additional diff.

## Operating behavior

- New actionable work goes to `TODO.md` as `[ ]`.
- Work finished in a feature change is marked `[x]` there; the archive is not edited in that change.
- Undecided design questions go to the live open-questions file, not `TODO.md`.
- Answered questions become `[x]`; resulting implementation work is copied to `TODO.md` before the question is swept.
- Investigation and experiment evidence goes to the appropriate sketch report rather than bloating either ledger; actionable follow-up work still returns to `TODO.md` or open questions.
- `TODO-archive.md` and the open-questions archive are written only by their GC commands.

## Smoke test

When a safe disposable repository or branch is available, verify behavior end to end:

1. Add one `- [ ]` TODO item and one `- [ ]` open question.
2. Mark both `[x]`.
3. Run `make todo-gc` and `make openq-gc`.
4. Confirm both items disappear from the live files and appear as single lines at the ends of the corresponding archives.
5. Run both commands again and confirm there is no further diff.

Do not leave smoke-test entries in the real repository unless they represent real work.
