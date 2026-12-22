# Open-questions ledger

Use this ledger for work blocked by a design decision. It is part of the TODO workflow, not a second task tracker.

## Files

Use the existing live/archive pair, never both:

- `docs/open-questions.md` and `docs/open-questions-archive.md`; or
- `docs/ja/open-questions.md` and `docs/ja/open-questions-archive.md` when Japanese documentation lives under `docs/ja/`.

If neither pair exists, use the `docs/ja/` pair when `docs/ja/` exists; otherwise use the `docs/` pair. Create the live file only when the first question is recorded:

```markdown
# Open questions

## Open questions
```

The archive does not need to exist before the first sweep. Do not read either file whole; use `rg` or read only the section being changed.

Once a decision makes work actionable, move that work to `TODO.md`.

## Decision destinations

Before resolving a question, infer the repository's document roles from existing documents and agent instructions. A current-specification document and a durable decision log have different ownership:

- the current-specification document states the resulting requirement or behavior;
- the durable decision log records the decision, rationale, rejected alternatives, and evidence links.

When both exist, update both. When only one exists, use it for the role it already plays. A sketch report remains evidence, not the decision record.

## Entry shape

Write each question as a checkbox item so the sweep can handle it mechanically:

```markdown
- [ ] **short-slug**: what is blocked; plausible options; decider or decision process; link to evidence.
```

Use the repository's documentation language. Put extended rationale in a linked design document or sketch report rather than nesting it in the ledger. Independent sub-questions may be nested as checkbox items.

## Answering a question

When the decision is made:

1. Change the item to `[x]` and put the decision first: `**決着:** ...` or the repository's equivalent term.
2. Propagate the decision to the repository documents according to their roles.
3. Add an indented propagation line to the item before it is swept. Use `Propagation:` in English and `反映:` in Japanese, and name every destination explicitly:

   ```markdown
     Propagation: decision=<link-or-none>; specification=<link-or-none>; implementation=<link-or-none>; todo=<link-or-none>
   ```

   Write `none(<reason>)` with a reason such as `not started`, `not required`, or `deferred until <condition>`. This line makes an implemented decision, a spec-only decision, and a deferred decision distinguishable after archiving.
4. Add actionable implementation work to `TODO.md` when any remains.
5. Leave the `[x]` item in the live ledger for the next sweep; do not edit the archive in the decision change.

If only part of the question was answered, split the unanswered part into a new `[ ]` item before marking the answered item `[x]`.

## Sweep

Trigger: at least one `[x]` entry in the live ledger. From the repository root, run the command for the live pair. For `docs/`:

```sh
go run ./.agents/skills/todo-md/scripts/todo-gc/main.go -w \
  -input docs/open-questions.md \
  -archive docs/open-questions-archive.md
```

For `docs/ja/`:

```sh
go run ./.agents/skills/todo-md/scripts/todo-gc/main.go -w \
  -input docs/ja/open-questions.md \
  -archive docs/ja/open-questions-archive.md
```

Here `[x]` means the question ended through a decision, rejection, or completed investigation; it does not imply that implementation finished. The archive is history, not a specification.
