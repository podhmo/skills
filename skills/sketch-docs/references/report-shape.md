# Sketch report shape and lifecycle

This reference expands the rules in `../SKILL.md`. Read it before creating a large investigation, reorganizing a sketch tree, or deciding what to delete.

## Recommended shape

A good report usually has these sections, translated into the repository's documentation language:

1. **Purpose** — what question or work pressure started the investigation, and what is out of scope.
2. **Conclusion / current answer** — the best current answer near the top, including uncertainty.
3. **Method** — inputs, versions, commits, commands, and environment needed to reproduce the evidence.
4. **Observations** — measurements and facts, with units and baselines.
5. **Interpretation** — inference clearly separated from observation.
6. **Rejected alternatives** — options that were considered and the evidence against them.
7. **Remaining work** — where the outcome went: TODO entries, open questions, decision documents, or explicit no-action.

Not every small note needs every heading. Do not omit the reproduction details for a performance, compatibility, or behavioral experiment.

## Index plus child reports

Use an index report when one theme spans several independent experiments or implementations. The index should state scope and link to child reports; each child should be readable without scanning the whole theme.

Example shape:

```text
docs/sketch/ja/profiling.md          # scope and links
docs/sketch/ja/profiling-go.md       # one implementation/language/backend
docs/sketch/ja/profiling-wasm.md     # another backend
docs/sketch/ja/profiling-guide.md    # reusable procedure, if truly reusable
```

Do not turn the index into a permanent table of contents for unrelated work.

## Evidence boundaries

Preserve information that code, tests, or the current design documentation cannot cheaply reconstruct:

- why an option was rejected;
- exact measurements and conditions that changed a decision;
- invariants or pitfalls discovered during a spike;
- migration evidence needed to understand a decision later.

Do not preserve information merely because it was produced during execution. Command transcripts, generated inventories, task-by-task progress logs, and raw profiler output are usually noise. Distill them. If they must be reproducible, record the command and input instead.

## Language and naming

Follow the repository. Common patterns are intentionally different:

- some repositories use topic-prefixed names such as `experiment-<slug>.md` or `exploration-<slug>.md`;
- some repositories use date-prefixed names such as `YYYY-MM-DD-<slug>.md`;
- some keep both `docs/sketch/` and `docs/sketch/ja/`, while others use only one tree.

The reusable rule is not one filename shape. The rule is: inspect local convention, keep one topic per file, keep links stable, and write in the language tree the repository uses for that audience. For a new repository with no convention, date-prefixed names are the safest default because they sort chronologically and stay stable.

## Lifecycle

### During investigation

Keep the report compact but honest. Record failed experiments when they eliminate a plausible path; omit mechanical trials that taught nothing.

### When the investigation produces work

- Copy implementation work into `TODO.md` as independent actionable entries.
- Copy unresolved design pressure into the open-questions ledger when that workflow exists.
- Do not leave implicit follow-up work only in prose at the end of the report.

### When a decision is made

Distill the decision into the repository's decision/design/specification document. Link from that durable document back to the sketch report for evidence. The sketch report may then be marked `done` or `triaged`, but do not rewrite it into a spec.

### When implementation finishes

Keep the report if it preserves rationale, rejected alternatives, or hard-to-reproduce evidence. Delete only material that is purely temporary, fully reconstructed by current code/tests, and not linked as evidence. When deleting, remove inbound links first.

## Common failure modes

- **Hidden spec**: the implementation follows a sketch file while the stable spec says nothing. Fix by promoting the durable rule.
- **Log dump**: raw output is committed without interpretation. Fix by replacing it with the conclusion, measurements, and reproduction command.
- **Evergreen lie**: an old report reads as if it describes current behavior. Mark status, date updates, and correct stale conclusions.
- **Task ledger drift**: next actions accumulate only in the report. Move them to `TODO.md` or open questions.
- **Translation drift**: two language versions diverge. Keep one canonical report unless the repository explicitly maintains translations.
