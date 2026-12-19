# skills

Reusable [Agent Skills](https://agentskills.io/) for repository-local development workflows.

## Layout

Skill directories live under `skills/<name>/`:

```text
skills/<name>/
├── SKILL.md       # metadata + operating procedure
├── references/    # load-on-demand rules
└── scripts/       # supporting executables
```

The collection is runtime-neutral; client-specific directories are created only when a target repository adopts a skill.

## Skills

| Skill | Use |
| --- | --- |
| [`todo-md`](skills/todo-md/) | Maintain a repository-local TODO workflow, including open questions and investigation notes. |
| [`todo-md-init`](skills/todo-md-init/) | Install the `todo-md` workflow in a repository. |

## The todo-md workflow

`todo-md` keeps three kinds of work separate:

| Work | Live location | Terminal state |
| --- | --- | --- |
| Actionable implementation work | `TODO.md` | Completed entries are swept to `TODO-archive.md` |
| Undecided design questions | `docs/open-questions.md` or `docs/ja/open-questions.md` | Answered entries are swept to the matching archive |
| Investigation evidence | `docs/sketch/` or `docs/sketch/ja/` | Remains as a dated report; actions and questions are routed back to the ledgers |

The detailed operating rules live in [`skills/todo-md/SKILL.md`](skills/todo-md/SKILL.md). Open-question and sketch-report rules are loaded only when needed from `references/`.

### File lifecycle

Installation creates only the skill copy, runtime symlinks, and the agent-instruction pointer. Ledger files are lazy:

| File | Created when | Written by |
| --- | --- | --- |
| `TODO.md` | The first actionable task is recorded | The agent or maintainer |
| `open-questions.md` | The first undecided design question is recorded | The agent or maintainer |
| `docs/sketch/...` | An investigation needs durable evidence | The agent or maintainer |
| `*-archive.md` | The first sweep moves completed entries | `todo-gc` only |

There is no scaffolded `Makefile`, tool shim, ledger template, archive template, or empty report tree. The sweep mechanism is owned by the Go command and its tests; the documents carry only the operating rules.

### Install in a target repository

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

### Sweep completed entries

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

## Constraints

- Skill content is context-independent: no originating repository, issue, PR, or repository-specific URL.
- `SKILL.md` contains the operating procedure; extended rules live in `references/`.
- The GC tool is dependency-free Go and sweeps either `TODO.md` or an explicit live/archive pair.

## Validation

```sh
python3 scripts/validate_skills.py
scripts/smoke_test.sh
cd skills/todo-md/scripts/todo-gc && go test ./...
```
