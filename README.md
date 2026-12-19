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
| [`todo-md`](skills/todo-md/) | Maintain a repository-local TODO workflow, including open questions and investigation notes. |
| [`todo-md-init`](skills/todo-md-init/) | Install the `todo-md` workflow in a repository. |

## Adoption

Each skill directory owns its usage documentation. Start with the skill's `README.md` when present, then use `SKILL.md` for the operating procedure. Installer skills such as `todo-md-init` run from a checkout or installation of this collection and are not copied into target repositories unless their own instructions say so.

## Constraints

- Skill content is context-independent: no originating repository, issue, PR, or repository-specific URL.
- `SKILL.md` contains the operating procedure; extended rules live in `references/`.

## Validation

```sh
python3 scripts/validate_skills.py
scripts/smoke_test.sh
cd skills/todo-md/scripts/todo-gc && go test ./...
```
