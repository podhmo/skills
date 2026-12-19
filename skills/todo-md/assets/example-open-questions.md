# Open questions

## Open questions

- [ ] **error-format**: the CLI needs machine-readable errors before scripting can rely on it. Options: JSON Lines, a stable text envelope, or no machine format. Decider: repository owner. Evidence: [error probe](docs/sketch/error-probe.md).
- [ ] **plugin-layout**: packaging blocks adoption in client tools. Options: one plugin per skill, one grouped plugin, or plain skill copying. Decider: repository owner.
  - [x] **grouped-plugin**: **決着:** distribute related lightweight workflow skills as one collection. The next sweep moves this child to the archive as a line starting with `plugin-layout > `.

## Future work

- Windows-native path handling — deferred until a concrete Windows user need exists.
