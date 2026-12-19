# Why open questions have a separate ledger

`TODO.md` is for work whose direction is already decided. Mixing unresolved design questions into it makes the task list look actionable when it is not, and makes decision review difficult because open questions are scattered among implementation chores.

The open-questions ledger has a different lifecycle:

1. record the decision pressure, options, evidence, and decider;
2. answer the question and record the outcome;
3. move implementation work to `TODO.md`;
4. sweep the resolved question into an append-only archive.

The archive exists for the same reason as the TODO archive: live files must stay small enough to scan, while resolved questions remain searchable history. The sweep is asynchronous so parallel branches do not conflict on the archive.
