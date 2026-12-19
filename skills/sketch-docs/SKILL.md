---
name: sketch-docs
description: Maintain lightweight repository-local research, experiment, spike, and measurement reports under docs/sketch or docs/sketch/ja. Use when creating or updating exploratory notes, recording evidence for TODO/open-questions work, splitting investigation reports, or distilling results into design and decision documents.
license: MIT
metadata:
  version: "0.1.0"
---

# Sketch docs upkeep

## Role

`docs/sketch/` and `docs/sketch/ja/` hold evidence and working memory: research notes, experiment reports, measurements, spikes, and rejected alternatives. They are records, not normative specifications.

Keep the lanes separate:

- actionable work belongs in `TODO.md`;
- unresolved decisions belong in the open-questions ledger when the repository uses one;
- durable decisions and current design belong in the repository's decision/design/specification documents;
- sketch documents support those lanes with evidence, context, and reproduction details.

Do not use a sketch file as a task list, a dumping ground for raw logs, or a place where the current specification secretly lives.

## Locate the convention before writing

Inspect the repository's agent instructions, documentation layout, existing `docs/sketch/README*`, and neighboring reports first. Follow the repository's existing convention when one exists.

Choose the language tree deliberately:

- use `docs/sketch/ja/` for Japanese reports, especially in repositories whose maintainer-facing documentation is Japanese;
- use `docs/sketch/` for English reports;
- do not create parallel translations unless the repository explicitly requires them.

Match the dominant local filename pattern. If there is no convention, use `YYYY-MM-DD-<slug>.md`, where the date is the creation date. Once a report is linked, do not rename it just because the content evolved; update the body instead.

## Writing or updating a report

Keep one investigation per file. Split a broad investigation into an index report plus focused child reports rather than making one file grow without a shape.

Start with enough metadata for a later reader:

- creation date and, when updated, the update date;
- status such as `active`, `triaged`, or `done`;
- links to the motivating TODO item, open question, design note, or decision draft.

Put the conclusion or current best answer near the top. Then record only the evidence that is expensive to reconstruct:

- purpose and scope;
- exact input, commit/version, environment, and commands for experiments;
- measurements with units and comparison baselines;
- external sources and confirmation dates for research;
- observations separated from interpretation;
- rejected alternatives and why they were rejected;
- remaining uncertainty and follow-up lanes.

Do not paste bulky raw output. Distill the result and keep the reproduction command instead. Small evidence files may live beside the report when they are necessary inputs, but generated caches and large logs do not belong in the report tree.

When continuing the same investigation, update the existing report and date the update. If a conclusion was wrong, add a correction rather than silently rewriting history. For the full report shape and lifecycle rules, read [references/report-shape.md](references/report-shape.md).

## Connecting results back to work

A sketch report is not complete just because it is written. Before finishing the investigation, route its outcome:

1. copy actionable implementation work into `TODO.md`;
2. copy unresolved decision pressure into the open-questions ledger;
3. when a decision is made, distill the decision into the repository's normal decision/design/specification document and link back to the sketch report as evidence;
4. leave the sketch report as historical evidence, not as the current normative text.

Stable documentation may link to a sketch report for evidence, but it must state the durable conclusion itself rather than requiring readers to reconstruct it from the investigation log.
