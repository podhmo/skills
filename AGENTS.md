# AGENTS.md

This repository is a collection of reusable Agent Skills.

## Conventions

- Keep each skill in `skills/<name>/`; `<name>` must equal the `name` frontmatter value in `SKILL.md`.
- Keep skill content context-independent: no originating-repository links, repository URLs, or repository-specific examples.
- Keep `SKILL.md` operational. Put extended rules in `references/` and templates in `assets/`.
- Update the root `README.md` skill table when adding or renaming a skill.
- Do not commit target-repository scaffold output.

## Validation

```sh
python3 scripts/validate_skills.py
scripts/smoke_test.sh
cd skills/todo-md/scripts/todo-gc && go test ./...
```
