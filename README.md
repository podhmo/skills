# skills

Reusable [Agent Skills](https://agentskills.io/) for repository-local development workflows.

## Layout

Skill directories live under `skills/<name>/`:

```text
skills/<name>/
├── SKILL.md       # metadata + operating procedure
├── references/    # load-on-demand rules
├── assets/        # templates
└── scripts/       # supporting executables
```

The collection is runtime-neutral; client-specific directories are created only when a target repository adopts a skill.

## Skills

| Skill | Use |
| --- | --- |
| [`todo-md`](skills/todo-md/) | Maintain a repository-local TODO workflow, including open questions and investigation notes. |
| [`todo-md-init`](skills/todo-md-init/) | Add the `todo-md` workflow to a repository. |

## Adoption

For a new target repository, activate `todo-md-init` from a checkout or installation of this collection. It creates missing ledger files, vendors one canonical `skills/todo-md/` copy, exposes relative symlinks for agent runtimes and `tools/todo-gc`, adds `make todo-gc` / `make openq-gc`, and updates agent instructions without overwriting existing content.

For day-to-day work in a scaffolded repository, use only `todo-md`. A generic installer can expose it directly:

```sh
npx skills add podhmo/skills -s todo-md --symlink
```

## Constraints

- Skill content is context-independent: no originating repository, issue, PR, or repository-specific URL.
- `SKILL.md` contains the operating procedure; extended rules and templates live in `references/` and `assets/`.
- The GC tool is dependency-free Go and sweeps either `TODO.md` or an explicit live/archive pair.
