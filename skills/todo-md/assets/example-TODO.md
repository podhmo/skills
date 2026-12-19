# TODO

## To Be Implemented

### Example feature area

- [ ] **Short actionable title** ([design](docs/design.md)): one line of
  context. Entries stay brief — detail lives in linked docs.
- [-] **Partially-done work** ([design](docs/design.md)): a `[-]` parent
  stays open while it has open children.
  - [ ] **Open child task**: details and links go here.
  - [x] **Completed child**: marked but not yet swept — the next GC pass
    moves it to the archive as one line prefixed with
    `Partially-done work > `.
    - [x] **Completed grandchild**: swept as its own line prefixed with
      `Partially-done work > Completed child > `.
- [x] **Just-finished item**: feature PRs only mark `[x]`; they never edit
  `TODO-archive.md` themselves.

### Future work
