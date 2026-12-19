## Lightweight task ledgers

- `TODO.md` / `TODO-archive.md`: follow `.agents/skills/todo-md/SKILL.md` whenever adding, completing, or sweeping tasks. `TODO.md` is actionable work only; feature changes mark completed entries `[x]` and do not edit the archive.
- Open questions: follow `.agents/skills/open-questions/SKILL.md` for unresolved design decisions and future work. Once a question becomes actionable, move the work to `TODO.md`.
- Run `make todo-gc` to sweep completed TODO entries and `make openq-gc` to sweep resolved open questions. Archives are append-only and should be written only by those commands.
