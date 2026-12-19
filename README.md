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

## Adoption

For a new target repository, activate `todo-md-init` from a checkout or installation of this collection. It installs one canonical `skills/todo-md/` copy, exposes it through relative symlinks for agent runtimes, and adds a short pointer to agent instructions. It does not create ledger files, archives, report directories, a `Makefile`, or a `tools/todo-gc` symlink. Ledgers and reports are created on first use; archives are created by the first sweep.

For day-to-day work in an installed repository, use only `todo-md`.

## Constraints

- Skill content is context-independent: no originating repository, issue, PR, or repository-specific URL.
- `SKILL.md` contains the operating procedure; extended rules live in `references/`.
- The GC tool is dependency-free Go and sweeps either `TODO.md` or an explicit live/archive pair.
