# FPS export exclusions manifest

`Release/Scripts/stage-fps.sh` reads this file; it carries no list of its own. If
the question is "why was this removed from the FPS repository?", the answer is a
row below.

Paths are relative to the FPS root, which is `f6/FPS`. The export comes from
`git archive <commit>:FPS`, so anything untracked or gitignored (`Data/`,
`Libraries/`, `Components/Hide …/`,
`TestResults/`, `userPreferences*`, `Project/DerivedData/`, `Project/Trash/`) is never there to
remove.

Rules the script understands (the same two as `exclusions.md`):

* `strip` removes the path (a file, a directory tree, or a shell glob without `**`).
* `strip-name` removes every file or directory with that exact name, at any depth.

Only rows whose Path cell is a single backticked string are read.

## Rows

| Path | Rule | Reason |
|---|---|---|
| `Components/Foundation 6.4DProject symlink` | strip | Absolute-style link into `f6`; dangling anywhere else (untracked in `f6`, so normally absent from the archive) |
| `CLAUDE.md` | strip-name | Agent instructions (`Project/Sources/Methods/CLAUDE.md`) |
| `.DS_Store` | strip-name | Finder metadata |
