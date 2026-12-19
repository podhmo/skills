# Why the task tracker is organized this way

This scheme was developed after a real project tracker became unreadable: the live file grew to roughly 135 KB because completed `[x]` items accumulated for months and entries carried full fix narratives. At that point the tracker no longer worked as a task tracker — nobody, human or LLM, could read it whole.

Several alternative organizations were implemented and compared. The single-archive scheme (`TODO.md` + `TODO-archive.md`) won because it preserved the important invariant:

**The tracker holds actionable work only. Detail lives in linked docs, archives, or git history, never inline.**

One deliberate looseness: consolidation is *asynchronous GC*, not part of the completing PR. Feature branches just mark `[x]` (or delete); a later sweep appends stragglers to the archive. That keeps `TODO-archive.md` conflict-free across parallel branches and moves every judgment call (parent renames, ancestor chains) into one place — the GC pass.

The archive is **always greppable**: every item is one physical line that starts with its ancestor chain (`- [x] A > B > **C**: ...`). A verbatim nested layout is pleasant to read but bad to search: an `rg` hit is often a fragment whose owner sits dozens of lines above. With one line per item, the hit itself is the whole entry, path included. Because the rule is mechanical, it is enforced by the bundled tool rather than by hand.
