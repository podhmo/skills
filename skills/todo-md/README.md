# todo-md

A repository-local workflow for actionable tasks, undecided design questions, investigation evidence, and append-only archives.

This README is the human-facing overview. The operating rules for agents are in [`SKILL.md`](SKILL.md); open-question and sketch-report rules are loaded only when needed from `references/`.

## Ownership

| Work | Live location | Terminal state |
| --- | --- | --- |
| Actionable implementation work | `TODO.md` | Completed entries are swept to `TODO-archive.md` |
| Undecided design questions | `docs/open-questions.md` or `docs/ja/open-questions.md` | Answered entries are swept to the matching archive |
| Investigation evidence | `docs/sketch/` or `docs/sketch/ja/` | Remains as a dated report; actions and questions are routed back to the ledgers |

## File lifecycle

Installation creates only the skill copy, runtime symlinks, and the agent-instruction pointer. Ledger files are lazy:

| File | Created when | Written by |
| --- | --- | --- |
| `TODO.md` | The first actionable task is recorded | The agent or maintainer |
| `open-questions.md` | The first undecided design question is recorded | The agent or maintainer |
| `docs/sketch/...` | An investigation needs durable evidence | The agent or maintainer |
| `*-archive.md` | The first sweep moves completed entries | `todo-gc` only |

There is no scaffolded `Makefile`, tool shim, ledger template, archive template, or empty report tree. The sweep mechanism is owned by the Go command and its tests; the documents carry only the operating rules.

## Install in a target repository

The normal installation path is `todo-md-init`, because it handles existing files, runtime symlinks, and instruction conflicts. A minimal manual installation looks like this from the target repository root:

```sh
mkdir -p skills .agents/skills
cp -R /path/to/this-collection/skills/todo-md skills/todo-md
ln -s ../../skills/todo-md .agents/skills/todo-md
```

Replace `/path/to/this-collection` with the checkout or installation path. If `.claude/skills/` or `.devin/skills/` already exists, add the same relative symlink there; do not create those directories only for this skill.

Add this block to `AGENTS.md` when the heading is absent, creating `AGENTS.md` first if needed:

```markdown
## Lightweight task ledgers

Use `.agents/skills/todo-md/SKILL.md` for `TODO.md`, open questions, investigation sketch reports, and archive GC.
```

## Sweep completed entries

For `TODO.md`, run from the repository root:

```sh
go run ./.agents/skills/todo-md/scripts/todo-gc/main.go -w
```

For an open-questions pair, pass the live and archive files explicitly. For a Japanese documentation tree:

```sh
go run ./.agents/skills/todo-md/scripts/todo-gc/main.go -w \
  -input docs/ja/open-questions.md \
  -archive docs/ja/open-questions-archive.md
```

The commands are intentionally direct: adding a `Makefile` or tool shim would create another file only to hide one command.
