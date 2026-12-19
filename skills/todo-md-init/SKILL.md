---
name: todo-md-init
description: Use when introducing the lightweight repository-local TODO.md workflow into a repository that does not already have it.
license: MIT
metadata:
  version: "0.3.0"
---

# Scaffold the lightweight TODO workflow

This is a **meta-skill** run once against a target repository. It is not normally copied into the target repository. It expects the sibling skill `todo-md` from the same collection to be available next to this skill directory. Open-questions and sketch-report guidance are included in `todo-md`.

## Guardrails

- Work in the target repository root, not in the skill collection.
- Never overwrite an existing `TODO.md`, archive, open-questions file, `Makefile`, or `AGENTS.md`.
- If any piece already exists, integrate only the missing pieces and report every adaptation.
- Keep the workflow lightweight. Do not add issue tracker dependencies, repository URLs, services, or required GitHub state.

## Procedure

### 1. Inventory the target repository

Check for:

- `TODO.md` and `TODO-archive.md`
- `docs/open-questions.md` / `docs/open-questions-archive.md`
- `docs/ja/open-questions.md` / `docs/ja/open-questions-archive.md`
- `docs/sketch/` and `docs/sketch/ja/`
- `.agents/skills/`, `.claude/skills/`, `.devin/skills/`
- `Makefile`, `AGENTS.md`, `CLAUDE.md`
- the dominant documentation language and whether `docs/ja/` exists

If the repository already has a conflicting task-tracker policy in `AGENTS.md` or equivalent instructions, stop and ask how to reconcile it rather than silently replacing it.

### 2. Choose ledger paths

Use the existing open-questions pair when present. Otherwise choose:

- `docs/ja/open-questions.md` and `docs/ja/open-questions-archive.md` when the repository keeps Japanese documentation under `docs/ja/`;
- otherwise `docs/open-questions.md` and `docs/open-questions-archive.md`.

`TODO.md` and `TODO-archive.md` always live at the repository root.

### 3. Install the runtime skill behind symlinks

Let `<collection-skills-dir>` be the directory that contains this `todo-md-init` skill and its sibling. It must also contain `todo-md/`; if it does not, stop and use a complete checkout or installation of the collection.

Use one canonical vendored copy at `skills/todo-md/` in the target repository, then expose it to agent runtimes through relative symlinks. Do not place a second real copy under `.agents/skills/`:

```sh
mkdir -p skills .agents/skills
cp -R <collection-skills-dir>/todo-md skills/todo-md
ln -s ../../skills/todo-md .agents/skills/todo-md
```

If either destination already exists, do not overwrite it or nest another copy inside it. Inspect the existing file, copy, or symlink, then either keep it or update it deliberately as a separate reported change.

If the target repository already uses another client-specific skill directory such as `.claude/skills/` or `.devin/skills/`, mirror the same relative symlink there according to the repository's existing convention. Do not create multiple competing real copies just because several clients might exist. `.agents/skills/` is the default entrypoint for this workflow.

If the filesystem cannot use symlinks, copying `skills/todo-md/` to the runtime directory is an acceptable fallback, but report it as a deviation.

Do **not** copy `todo-md-init` into the target repository. Do not create `docs/sketch/` or `docs/sketch/ja/` during scaffolding; the installed `todo-md` skill's report guidance is used only when an actual investigation begins.

### 4. Expose the GC tool as repository tooling

Expose the bundled tool through a stable relative symlink when it is absent:

```sh
mkdir -p tools
ln -s ../skills/todo-md/scripts/todo-gc tools/todo-gc
```

If `tools/todo-gc` already exists, do not overwrite it during scaffolding. The symlink keeps one canonical copy of the tool inside `skills/todo-md`. If symlinks are unavailable, copying the directory is an acceptable fallback, but report it as a deviation.

### 5. Create missing ledger files

Copy these templates only when the destination is absent:

| Template in `todo-md` assets | Destination |
| --- | --- |
| `todo-md/assets/TODO.template.md` | `TODO.md` |
| `todo-md/assets/TODO-archive.template.md` | `TODO-archive.md` |
| `todo-md/assets/open-questions.template.md` | chosen live open-questions path |
| `todo-md/assets/open-questions-archive.template.md` | chosen archive path |

Create `docs/` or `docs/ja/` first when needed. If the installed runtime skill path is not `.agents/skills/todo-md`, adjust the path mentioned in the `TODO.md` header to the actual path.

### 6. Add or update Makefile targets

If no `Makefile` exists, create one from [assets/Makefile.snippet](assets/Makefile.snippet), replacing `@OPENQ@` and `@OPENQ_ARCHIVE@` with the chosen relative paths.

If a `Makefile` exists, append only missing targets. Preserve existing formatting and do not overwrite an existing `todo-gc` or `openq-gc` target; instead report the conflict and use the existing target after inspecting it.

### 7. Update agent instructions

If `AGENTS.md` is absent, create it with `# AGENTS.md`, a blank line, and then the contents of [assets/AGENTS.snippet.md](assets/AGENTS.snippet.md).

If present, append the snippet as a small section only when it does not already describe this workflow. Keep existing repository instructions first. If the repository uses another primary agent-instruction file, mirror only the short pointer there according to existing convention; do not duplicate the full rules.

### 8. Validate the scaffold

From the target repository root:

```sh
cd tools/todo-gc && go test ./...
cd <repo-root>
make todo-gc
make openq-gc
```

On a freshly scaffolded empty ledger the two make commands should be idempotent no-ops. If pre-existing ledger files were adopted rather than created, first run the tools without `-w` so unresolved `[x]` structures are reported instead of rewritten blindly.

Finally inspect `git status` and report exactly which files were created, copied, or edited. See [references/scaffold-checklist.md](references/scaffold-checklist.md) for the acceptance checklist.
