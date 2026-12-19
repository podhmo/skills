# AGENTS.md

This repository is a collection of reusable Agent Skills.

## Conventions

- Keep each skill in `skills/<name>/`; `<name>` must equal the `name` frontmatter value in `SKILL.md`.
- Keep reusable skill content context-independent. Do not add originating-repository issue links, PR links, repository URLs, or repository-specific examples to the reusable skills. Relative links and neutral examples are fine.
- Keep `SKILL.md` focused on instructions needed on every activation. Move long background, edge cases, and templates to `references/` or `assets/`.
- Update the root `README.md` skill table when adding or renaming a skill.
- Do not copy generated or target-repository scaffold files into this repository.

## Validation

Before committing:

```sh
cd skills/todo-md/scripts/todo-gc && go test ./...
python3 scripts/validate_skills.py
```
