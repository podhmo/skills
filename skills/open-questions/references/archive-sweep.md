# Open-questions archive sweep rules

The sweep uses the same mechanical checkbox GC as `TODO.md`, but the meaning of `[x]` is different: here it means the **question is resolved**, not necessarily that implementation is finished.

## Move criteria

1. `[x]` means the question itself ended through a decision, rejection, or completed investigation. Move it to the archive even when follow-up implementation remains; that work belongs in `TODO.md`.
2. If independent residual questions are embedded in an item, split those residuals into new `[ ]` live entries before archiving the parent. The archived parent keeps its original wording.
3. `[ ]` entries stay live.
4. Checkbox-less future-work entries stay live. They record deferred or rejected-for-now possibilities, not resolved questions.
5. The archive is history, not a normative specification. Preserve item wording and relative links; normalize only the physical layout.
6. Keep the live file limited to questions that still need attention. Remove empty temporary category headings when hand-editing, but prefer a flat structure so the tool can remain mechanical.

## Tool use

The normal scaffolded command is:

```sh
make openq-gc
```

Direct file-pair mode looks like this:

```sh
cd tools/todo-gc && go run . -w \
  -input ../../docs/open-questions.md \
  -archive ../../docs/open-questions-archive.md
```

The tool flattens each archived item to one physical line with its ancestor chain. This is intentional: `rg` should return enough context in one hit. Keep open-question entries concise and move long rationale into linked notes so flattening does not destroy important structure.

If the tool warns that a resolved item still has an open child, do not force the sweep. Either split/answer the child, or change the parent back to `[ ]` / `[-]` until the decomposition is accurate.
