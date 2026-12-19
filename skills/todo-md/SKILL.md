---
name: todo-md
description: Use when maintaining a lightweight repository-local TODO workflow with open questions and investigation sketch reports.
license: MIT
metadata:
  version: "0.2.0"
---

# TODO.md upkeep

## Files

- `TODO.md` — actionable work only: `[ ]` open, `[-]` partially done.
- `TODO-archive.md` — append-only flat log of completed entries.

Do not read either file whole as routine operation. Use `rg` or read only the relevant section. Detail belongs in linked design docs, not in the tracker.

## Adding a task

Append `- [ ]` under `## To Be Implemented`: a bold title, 1–3 sentences of what remains, and relative links to relevant design docs or external references when needed. Bugs found mid-task get an entry too. Never write done-work narratives here.

Do not add work that still needs a design decision. If implementation is blocked by a question, record it in the repository's open-questions ledger (`docs/open-questions.md` or `docs/ja/open-questions.md`, never both). Move it back here only after the decision makes it actionable. Read [references/open-questions.md](references/open-questions.md) before creating, answering, or sweeping open-question entries.

## Investigation notes

When implementation or decision work needs research, experiments, spikes, or measurements, create a lightweight snapshot report under `docs/sketch/` or `docs/sketch/ja/`. The report is evidence, not a normative specification; route actionable work back to `TODO.md` and unresolved decisions to open questions. Read [references/sketch-reports.md](references/sketch-reports.md) before creating or updating report files.

## Completing a task

In the PR or change that lands the work, mark the entry `- [x]` and leave it; deleting it outright is also fine. Completed children of a still-open `[-]` parent are marked the same way; the parent stays until its last open child resolves.

**Do not edit `TODO-archive.md` in a feature PR.** Consolidation is asynchronous so the archive can never conflict between branches.

Before reporting a work stream as exhausted or done, record leftovers, residual boundaries, and fix-worthy gaps as `[ ]` entries.

## Merge and rebase conflicts

When `TODO.md` conflicts, the version on the base branch is the starting point. Re-apply only the branch's own open `- [ ]` / `- [-]` entries. Do not resurrect entries that the base branch has already completed or removed.

## GC: consolidating completed entries

When `[x]` entries accumulate, any session may run the sweep; there is no fixed schedule. Prefer the repository target:

```sh
make todo-gc
```

If the repository has no target, run the bundled tool directly. Here `<skill-dir>` means the directory containing this `SKILL.md`, and `<repo-root>` is the target repository root:

```sh
cd <skill-dir>/scripts/todo-gc && go run . -w <repo-root>
```

Without `-w`, the tool only reports and exits nonzero when a file would change. Read [references/gc.md](references/gc.md) before changing the sweep rules or working around the tool.

Only GC writes to `TODO-archive.md`, so the file stays append-only and conflict-free.

## Reading the archive

Never read it whole. `rg <symbol>` returns the matching item with its ancestor chain on the same line; read neighbouring lines (`rg -C 3`) only to see its siblings.

See [references/why.md](references/why.md) for the background of this scheme.
