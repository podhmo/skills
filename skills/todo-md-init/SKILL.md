---
name: todo-md-init
description: Use when adding the repository-local todo-md workflow to a repository.
license: MIT
metadata:
  version: "0.3.0"
---

# Scaffold the todo-md workflow

This meta-skill runs once against a target repository. It requires the sibling `todo-md/` skill directory from the same collection.

## Invariants

- Work in the target repository root.
- Existing user content is authoritative. Never overwrite `TODO.md`, an archive, an open-questions file, `Makefile`, `AGENTS.md`, an installed skill copy, or an existing symlink.
- If a destination exists, inspect it and either reuse it or report the conflict; do not nest a second copy inside it.
- Keep `skills/todo-md/` as the one canonical copy. Agent runtime entrypoints and `tools/todo-gc` are relative symlinks to it.
- Do not add issue-tracker dependencies, repository URLs, services, or required GitHub state.

## Procedure

### 1. Inventory

Check for:

- `TODO.md` and `TODO-archive.md`
- `docs/open-questions.md` / `docs/open-questions-archive.md`
- `docs/ja/open-questions.md` / `docs/ja/open-questions-archive.md`
- `docs/sketch/` and `docs/sketch/ja/`
- `.agents/skills/`, `.claude/skills/`, `.devin/skills/`
- `Makefile`, `AGENTS.md`, `CLAUDE.md`
- the dominant documentation language and whether `docs/ja/` exists

If repository instructions already define a conflicting task-tracker policy, stop and ask how to reconcile it.

### 2. Choose ledger paths

Use the existing open-questions live/archive pair. Otherwise use the `docs/ja/` pair when the repository keeps Japanese documentation under `docs/ja/`; otherwise use the `docs/` pair. Never create both pairs.

`TODO.md` and `TODO-archive.md` always live at the repository root.

### 3. Install the runtime skill

Let `<collection-skills-dir>` be the directory containing both `todo-md-init/` and `todo-md/`. If `todo-md/` is absent, stop and use a complete checkout or installation.

```sh
mkdir -p skills .agents/skills
cp -R <collection-skills-dir>/todo-md skills/todo-md
ln -s ../../skills/todo-md .agents/skills/todo-md
```

If `.claude/skills/` or `.devin/skills/` already exists, add the same relative symlink there; otherwise do not create that directory. When symlinks are unavailable, copy `skills/todo-md/` to the runtime directory and report that fallback.

Do not copy `todo-md-init` into the target repository. Do not create `docs/sketch/` or `docs/sketch/ja/`; the first real investigation creates the tree.

### 4. Expose the GC tool

```sh
mkdir -p tools
ln -s ../skills/todo-md/scripts/todo-gc tools/todo-gc
```

When symlinks are unavailable, copy the tool directory and report that fallback.

### 5. Create missing ledger files

Copy each template only when its destination is absent:

| Template in `todo-md` assets | Destination |
| --- | --- |
| `todo-md/assets/TODO.template.md` | `TODO.md` |
| `todo-md/assets/TODO-archive.template.md` | `TODO-archive.md` |
| `todo-md/assets/open-questions.template.md` | chosen live open-questions path |
| `todo-md/assets/open-questions-archive.template.md` | chosen archive path |

Create the destination parent directory before copying. If the runtime skill is not at `.agents/skills/todo-md`, adjust the skill path in the `TODO.md` header.

### 6. Add Makefile targets

If no `Makefile` exists, create one from [assets/Makefile.snippet](assets/Makefile.snippet), replacing `@OPENQ@` and `@OPENQ_ARCHIVE@` with the chosen relative paths.

If one exists, append only missing `OPENQ` / `OPENQ_ARCHIVE` variables, `.PHONY` entries, and `todo-gc` / `openq-gc` targets while preserving local formatting. If any of those names is already defined, inspect it. Reuse it only when it sweeps the chosen ledger pair; otherwise report the conflict instead of replacing it.

### 7. Update agent instructions

If `AGENTS.md` is absent, create it with `# AGENTS.md`, a blank line, and [assets/AGENTS.snippet.md](assets/AGENTS.snippet.md). If present, append the snippet only when the heading `## Lightweight task ledgers` is absent.

If another agent-instruction file is primary in the repository, add only `Task ledger rules: see AGENTS.md.` there; do not duplicate the workflow rules.

### 8. Validate and report

From the target repository root:

```sh
(cd tools/todo-gc && go test ./...)
make todo-gc
make openq-gc
```

On a freshly scaffolded empty ledger, both make targets are idempotent no-ops. When pre-existing ledgers were adopted, inspect a no-`-w` dry run before the first sweep; resolve warnings manually. Valid `[x]` entries may be swept.

Report created, reused, edited, skipped, and conflicting paths separately.
