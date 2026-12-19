# Open-questions ledger

Use this ledger when work is blocked by a design decision rather than by implementation effort. It is part of the lightweight TODO workflow, not a separate task tracker.

## Files

Locate the live ledger before editing:

- `docs/open-questions.md` with `docs/open-questions-archive.md`, or
- `docs/ja/open-questions.md` with `docs/ja/open-questions-archive.md` in repositories whose Japanese docs live under `docs/ja/`.

Use the existing pair. Never create both pairs. Do not read either file whole as routine operation; use `rg` or read only the relevant section.

The live file holds unresolved design questions and future work. Once a decision makes work actionable, move or copy the actionable part to `TODO.md`.

## Entry shape

Keep questions as checkbox list items so the archive sweep can handle them mechanically:

```markdown
- [ ] **short-slug-or-question**: what is blocked, the options, and who decides.
  Wrapped continuation lines are fine. Keep detail short and link relative design notes.
```

A good live entry names the decision pressure, plausible options, decider or decision process, and links to evidence. Write entries in the repository's normal documentation language. For a richer discussion, create a relative design or sketch note and link it instead of nesting a large argument under the item.

See [../assets/example-open-questions.md](../assets/example-open-questions.md) and [../assets/example-open-questions-archive.md](../assets/example-open-questions-archive.md) for concrete live/archive shapes, including nested sub-questions.

## Answering a question

When the decider answers:

1. Change the item to `[x]` and put the decision first: `**決着:** ...` or the repository's equivalent wording.
2. Record the decision in the repository's normal decision document when it has one.
3. Add actionable implementation work to `TODO.md`; do not leave it implicit in the answered question.
4. Leave the `[x]` item in the live file for the next archive sweep. Do not edit the archive in the decision PR.

If only part of the question was answered, split the remaining independent question into a new `[ ]` live item before marking the answered parent `[x]`.

## Archive sweep

When `[x]` entries accumulate, any session may run the sweep; there is no fixed schedule. Prefer the repository target:

```sh
make openq-gc
```

If the repository has no target but has the shared `todo-gc` tool in `tools/todo-gc`, run it in file-pair mode:

```sh
repo_root=$(pwd)
cd tools/todo-gc && go run . -w \
  -input "$repo_root/docs/open-questions.md" \
  -archive "$repo_root/docs/open-questions-archive.md"
```

Adjust both paths for `docs/ja/` repositories.

The meaning of `[x]` here is different from `TODO.md`: it means the question itself ended through a decision, rejection, or completed investigation, not necessarily that implementation is finished. Checkbox-less future-work entries stay live. The archive is history, not a normative specification.

Only the sweep writes to the open-questions archive, so it stays append-only and conflict-free. `rg <keyword>` should return a self-contained one-line entry with its ancestor chain.
