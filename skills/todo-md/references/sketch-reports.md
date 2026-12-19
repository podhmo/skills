# Sketch reports

Use `docs/sketch/` or `docs/sketch/ja/` for lightweight investigation snapshots: research notes, experiments, spikes, measurements, and rejected alternatives. They are evidence and working memory, not normative specifications.

Choose the language tree deliberately:

- use `docs/sketch/ja/` for Japanese reports;
- use `docs/sketch/` for English reports;
- do not create parallel translations unless the repository explicitly requires them.

Do not create an empty sketch tree during scaffolding. Create the first report only when a real investigation starts.

## Report shape

Keep one topic per file. Match the repository's existing filename pattern; if there is no convention, use `YYYY-MM-DD-<slug>.md`, where the date is the creation date. Once a report is linked, do not rename it merely because the content evolved.

A useful report has:

1. purpose and out-of-scope notes;
2. the current conclusion near the top, including uncertainty;
3. enough method detail to reproduce the evidence: inputs, versions, commits, commands, and environment;
4. observations with units and baselines, separated from interpretation;
5. rejected alternatives and the evidence against them;
6. the final routing of remaining work.

See [../assets/sketch-ja.template.md](../assets/sketch-ja.template.md) and [../assets/example-sketch-ja.md](../assets/example-sketch-ja.md) for a compact Japanese shape.

## Routing results

A sketch report is not the place where work disappears:

1. copy actionable implementation work into `TODO.md`;
2. copy unresolved decision pressure into the open-questions ledger;
3. when a decision is made, distill it into the repository's normal decision/design/specification document and link back to the report as evidence;
4. leave the report as historical evidence, not as the current normative text.

Avoid these failure modes:

- treating the report as a hidden specification;
- committing raw logs without conclusion or reproduction instructions;
- leaving stale reports that read as current behavior;
- accumulating next actions only in the report instead of `TODO.md` or open questions.
