---
name: open-questions
description: Maintain a repository open-questions ledger and open-questions archive for unresolved design decisions, deferred questions, and future work. Use when recording, answering, splitting, or sweeping questions that are not yet actionable tasks.
license: MIT
metadata:
  version: "0.1.0"
---

# Open questions upkeep

## Files

Locate the live ledger before editing:

- `docs/open-questions.md` with `docs/open-questions-archive.md`, or
- `docs/ja/open-questions.md` with `docs/ja/open-questions-archive.md` in repositories whose Japanese docs live under `docs/ja/`.

Use the existing pair. Never create both pairs.

The live file holds unresolved design questions and future work. It is not a task list: once a decision makes work actionable, move or copy the actionable part to `TODO.md` and follow the `todo-md` workflow there.

Do not read either file whole as routine operation. Use `rg` or read only the relevant section.

## Entry shape

Keep entries as checkbox list items so the archive sweep can handle them mechanically:

```markdown
- [ ] **short-slug-or-question**: what is blocked, the options, and who decides.
  Wrapped continuation lines are fine. Keep detail short and link relative design notes.
```

Write entries in the repository's normal documentation language. For a richer discussion, create a relative design/sketch note and link it instead of nesting a large argument under the item. Nested checkbox children are acceptable only when a question truly decomposes into sub-questions.

A good live entry names:

1. the blocked work or decision pressure,
2. the plausible options,
3. the decider or decision process,
4. links to evidence, using relative repository paths where possible.

## Answering a question

When the decider answers:

1. Change the item to `[x]` and put the decision in the entry first: `**決着:** ...` or the repository's equivalent wording.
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
cd tools/todo-gc && go run . -w \
  -input ../../docs/open-questions.md \
  -archive ../../docs/open-questions-archive.md
```

Adjust both paths for `docs/ja/` repositories. Read [references/archive-sweep.md](references/archive-sweep.md) before changing sweep rules or doing a manual sweep.

Only the sweep writes to `open-questions-archive.md`, so the archive stays append-only and conflict-free.

## Reading the archive

Never read it whole. `rg <keyword>` should return a self-contained one-line entry with its ancestor chain. Read neighbouring lines only to see related decisions.
