---
name: todo-md-init
description: Use when installing the repository-local todo-md workflow in a repository.
license: MIT
metadata:
  version: "0.3.0"
---

# Install the todo-md workflow

This meta-skill runs once against a target repository. It requires the sibling `todo-md/` skill directory from the same collection.

## Invariants

- Work in the target repository root.
- Existing user content is authoritative. Never overwrite an installed skill copy, symlink, or agent-instruction file.
- If a destination exists, inspect it and either reuse it or report the conflict; do not nest a second copy inside it.
- Keep `skills/todo-md/` as the one canonical copy. Agent runtime entrypoints are relative symlinks to it when symlinks are supported.
- Do not create `TODO.md`, open-questions files, archives, or `docs/sketch/`; the runtime workflow creates them on first use.

## Procedure

### 1. Inspect the repository

Check `.agents/skills/`, `.claude/skills/`, `.devin/skills/`, `AGENTS.md`, and other primary agent-instruction files. If repository instructions already define a conflicting task-tracker policy, stop and ask how to reconcile it.

### 2. Install the runtime skill

Let `<collection-skills-dir>` be the directory containing both `todo-md-init/` and `todo-md/`. If `todo-md/` is absent, stop and use a complete checkout or installation.

```sh
mkdir -p skills .agents/skills
cp -R <collection-skills-dir>/todo-md skills/todo-md
ln -s ../../skills/todo-md .agents/skills/todo-md
```

If `.claude/skills/` or `.devin/skills/` already exists, add the same relative symlink there; otherwise do not create that directory. When symlinks are unavailable, copy `skills/todo-md/` to the runtime directory and report that fallback.

Do not copy `todo-md-init` into the target repository.

### 3. Update agent instructions

Use this block:

```markdown
## Lightweight task ledgers

Use `.agents/skills/todo-md/SKILL.md` for `TODO.md`, open questions, investigation sketch reports, and archive GC.
```

If `AGENTS.md` is absent, create it with `# AGENTS.md`, a blank line, and the block. If present, append the block only when the heading `## Lightweight task ledgers` is absent.

If another agent-instruction file is primary in the repository, add only `Task ledger rules: see AGENTS.md.` there.

### 4. Validate and report

From the target repository root:

```sh
test -f .agents/skills/todo-md/SKILL.md
go run ./.agents/skills/todo-md/scripts/todo-gc/main.go -h >/dev/null 2>&1
```

Report created, reused, edited, skipped, and conflicting paths separately.
