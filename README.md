# skills

Reusable [Agent Skills](https://agentskills.io/) for repository-local development workflows.

## Layout

Skill directories live under `skills/<name>/`:

```text
skills/<name>/
├── README.md      # optional human-facing overview
├── SKILL.md       # metadata + operating procedure
├── references/    # load-on-demand rules
└── scripts/       # supporting executables
```

The collection is runtime-neutral; client-specific directories are created only when a target repository adopts a skill.

## Skills

| Skill | Use |
| --- | --- |
| [`communication-init`](skills/communication-init/) | Apply personal communication, GitHub, and local verification defaults at session initialization. |
| [`todo-md`](skills/todo-md/) | Maintain a repository-local TODO workflow, including open questions and investigation notes. |
| [`todo-md-init`](skills/todo-md-init/) | Install the `todo-md` workflow in a repository. |
