# skills

Reusable [Agent Skills](https://agentskills.io/) for lightweight, repository-local development workflows.

## Layout

This repository follows the common public skill-collection layout:

```text
skills/
├── <skill-name>/
│   ├── SKILL.md       # required: metadata + agent instructions
│   ├── references/    # optional: load-on-demand details
│   ├── assets/        # optional: templates and examples
│   └── scripts/       # optional: executable supporting code
└── ...
```

The format itself is defined by the Agent Skills specification: a skill is a directory containing `SKILL.md`, with optional `references/`, `assets/`, and `scripts/`. Public collections such as Anthropic's skill repository and other cross-runtime skill collections commonly place those skill directories below a top-level `skills/` directory. This repository does the same instead of using a client-specific directory such as `.devin/skills`.

## Skills

| Skill | Purpose |
| --- | --- |
| [`todo-md`](skills/todo-md/) | Maintain a lightweight repository-local TODO workflow, including open-questions and investigation sketch reports. |
| [`todo-md-init`](skills/todo-md-init/) | Scaffold a repository so it can use the `todo-md` workflow. This is a meta-skill used from this collection; it is not normally copied into target repositories. |

## Adoption

For a repository that does not use this workflow yet, activate `todo-md-init` from a checkout or installation of this collection and let it scaffold the target repository. It creates the ledger files, vendors one canonical copy at `skills/todo-md/`, exposes it through relative symlinks such as `.agents/skills/todo-md`, adds `make todo-gc` / `make openq-gc`, and updates `AGENTS.md` without overwriting existing content. It does not create an empty sketch tree; investigation reports appear only when real work needs them.

For day-to-day work in an already scaffolded repository, the only runtime skill is `todo-md`; open-questions and sketch reports are reference material inside it.

A generic Agent Skills installer can link the runtime skill into a target repository:

```sh
npx skills add podhmo/skills -s todo-md --symlink
```

That command installs below the target repository's `.agents/skills/` directory in runtimes that use the generic layout. `todo-md-init` is intentionally excluded because it is the one-time scaffolding workflow.

## Design constraints

- Reusable skill content is context-independent: it must not depend on a particular repository, issue, PR, or repository URL.
- Operational instructions live in `SKILL.md`; detailed background and templates are progressively disclosed through `references/` and `assets/`.
- The bundled GC tool is dependency-free Go and is shared by both ledger types through its `-input` / `-archive` file-pair mode.
