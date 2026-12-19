# todo-gc sweep rules

Use the tool for every sweep; when the contract changes, change the tool rather than sweeping by hand:

```sh
make todo-gc
```

Direct form from the repository root:

```sh
repo_root=$(pwd)
cd tools/todo-gc && go run . -w "$repo_root"
```

Without `-w`, the tool is a dry run and exits 1 when a file would change. For another live/archive pair, pass both paths explicitly:

```sh
repo_root=$(pwd)
cd tools/todo-gc && go run . -w \
  -input "$repo_root/docs/open-questions.md" \
  -archive "$repo_root/docs/open-questions-archive.md"
```


## Sweep contract

1. Remove each `[x]` entry from the live ledger. If it has an open descendant, leave the subtree in place and print a warning.
2. Append every removed item to the end of the archive in document order as one physical line per item. Checkbox-less notes under a removed item are appended without a checkbox.
3. Prefix a child line with its ancestor chain: `- [x] A > B > **C**: ...`. An ancestor name is its bold title, else its text before the first colon, else its whole text; no checkbox marker is included.
4. Join wrapped lines with a space, except between non-ASCII characters or around Japanese punctuation. Preserve wording and links verbatim.
5. Preserve pre-existing archive entries. The tool does not rewrite them or migrate older archive formats.

Example:

```markdown
<!-- live ledger -->
- [x] **A**: one
  two.
  - [x] **B**: ...
  - [x] **C**: ...
    - [x] **D**: ...
  - 完了の条件: ...

<!-- appended to archive -->
- [x] **A**: one two.
- [x] A > **B**: ...
- [x] A > **C**: ...
- [x] A > C > **D**: ...
- A > 完了の条件: ...
```

