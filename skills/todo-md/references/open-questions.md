# Open-questions ledger

Use this ledger for work blocked by a design decision. It is part of the TODO workflow, not a second task tracker.

## Files

Use the existing live/archive pair, never both:

- `docs/open-questions.md` and `docs/open-questions-archive.md`; or
- `docs/ja/open-questions.md` and `docs/ja/open-questions-archive.md` when Japanese documentation lives under `docs/ja/`.

If neither pair exists, use the `docs/ja/` pair when `docs/ja/` exists; otherwise use the `docs/` pair. Do not read either file whole; use `rg` or read only the section being changed.

The live ledger contains unresolved design questions. Once a decision makes work actionable, move that work to `TODO.md`.

## Entry shape

Write each question as a checkbox item so the sweep can handle it mechanically:

```markdown
- [ ] **short-slug**: what is blocked; plausible options; decider or decision process; link to evidence.
```


Use the repository's documentation language. Put extended rationale in a linked design document or sketch report rather than nesting it in the ledger. Independent sub-questions may be nested as checkbox items.

## Answering a question

When the decision is made:

1. Change the item to `[x]` and put the decision first: `**決着:** ...` or the repository's equivalent term.
2. Record the decision in the repository's decision or design document when one exists.
3. Add actionable implementation work to `TODO.md`.
4. Leave the `[x]` item in the live ledger for the next sweep; do not edit the archive in the decision change.

If only part of the question was answered, split the unanswered part into a new `[ ]` item before marking the answered item `[x]`.

## Sweep

Trigger: at least one `[x]` entry in the live ledger. Prefer:

```sh
make openq-gc
```

Without that target, use the shared tool in file-pair mode:

```sh
repo_root=$(pwd)
cd tools/todo-gc && go run . -w \
  -input "$repo_root/docs/open-questions.md" \
  -archive "$repo_root/docs/open-questions-archive.md"
```

Use the `docs/ja/` paths when those are the live pair.

Here `[x]` means the question ended through a decision, rejection, or completed investigation; it does not imply that implementation finished. The archive is history, not a specification.
