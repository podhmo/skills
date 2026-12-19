## Lightweight task ledgers

- `TODO.md` / `TODO-archive.md`: follow `.agents/skills/todo-md/SKILL.md` whenever adding, completing, or sweeping tasks. `TODO.md` is actionable work only; feature changes mark completed entries `[x]` and do not edit the archive.
- Open questions: use the live `open-questions.md` ledger for unresolved design decisions and future work, following `.agents/skills/todo-md/references/open-questions.md`. Once a question becomes actionable, move the work to `TODO.md`.
- Investigation reports: follow `.agents/skills/todo-md/references/sketch-reports.md` when creating or updating research, experiment, spike, or measurement notes under `docs/sketch/` or `docs/sketch/ja/`. These reports are evidence, not normative specifications.
- Run `make todo-gc` to sweep completed TODO entries and `make openq-gc` to sweep resolved open questions. Archives are append-only and should be written only by those commands.
