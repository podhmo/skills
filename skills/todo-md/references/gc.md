# todo-gc sweep rules

Run the sweep with the tool, not by hand:

```sh
make todo-gc
```

The scaffolded form is normally run from the repository root:

```sh
repo_root=$(pwd)
cd tools/todo-gc && go run . -w "$repo_root"
```

Without `-w` it only reports, and exits 1 when a file would change. The tool can also sweep another markdown checkbox pair, which is how the open-questions ledger uses it:

```sh
repo_root=$(pwd)
cd tools/todo-gc && go run . -w \
  -input "$repo_root/docs/open-questions.md" \
  -archive "$repo_root/docs/open-questions-archive.md"
```

The paths above are examples; use the repository's actual live/archive paths.

## What the tool does

1. Delete each `[x]` entry from the input file. An `[x]` entry that still has an open child is left in place with a warning — fix the entry by hand. A plain `- ` note is never deleted on its own, but `[x]` entries under it are, with the note in their chain. Blank lines between an item and its indented children do not break the nesting.
2. Append it to the **end** of the archive as **one physical line per item**, so `rg <word>` on any word of any item returns a line that also names every ancestor:
   - Start the line with `- [x] `, then the ancestor chain, then the item: `- [x] A > B > **C**: ...`. Ancestors are named by their bold title (else the text before the first colon, else the whole text), with no `[ ]`/`[-]` marker. A top-level item has no chain. A drifted parent title is reconciled by its current text at GC time.
   - Join the item's wrapped lines into that one line (a space, except between Japanese characters). Keep the wording and links verbatim.
   - Never archive a subtree as one opaque block. A completed parent with `[x]` children goes first without them; each child, grandchild, and deeper descendant follows as its own line, in document order.
   - Plain `- ` notes without a checkbox (`完了の条件:`, `決めること:`) under an archived item get the same treatment without the checkbox: `- A > 完了の条件: ...`.
3. Normalize the rest of the archive into the same form (idempotently), so older multi-line entries and `> parent:` context lines never come back.

For example:

```markdown
<!-- input -->
- [x] **A**: one
  two.
  - [x] **B**: ...
  - [x] **C**: ...
    - [x] **D**: ...
  - 完了の条件: ...

<!-- appended to archive -->
- [x] **A**: one two.
- [x] A > **B**: ...
- [x] A > **C**: ...
- [x] A > C > **D**: ...
- A > 完了の条件: ...
```

Only GC writes to the archive, so the file stays append-only and conflict-free.

Edit the tool when the rule changes; do not work around it by hand.
