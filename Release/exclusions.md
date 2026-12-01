# Release exclusions manifest

`Release/Scripts/stage.sh` reads this file; it carries no list of its own. If the
question is "why was this removed from the release?", the answer is a row below.

Paths are relative to the repository root. The Foundation-Shell snapshot comes from
`git archive`, so anything untracked or gitignored (`Builds/`, `Data/`,
`DerivedData/`, `Logs/`, `Libraries/`, `userPreferences.*`, `*.4DSettings`
except the two tracked ones, `bbb_DELETE_*`) is never there to remove.

Rules the script understands:

* `strip` removes the path (a file, a directory tree, or a shell glob without `**`).
* `strip-name` removes every file or directory with that exact name, at any depth.
* `keep` is **not** removed; the row records a decision that it ships.
* `undecided` is **not** removed; the row records an open question (item 12).

Only rows whose Path cell is a single backticked string are read.

## Rows

| Path | Rule | Reason |
|---|---|---|
| `AgentNotes/Active/Fnd_Shell_Updater-Design.md` | strip | Internal design note, not for publication (Wayne, 2026-11-22) |
| `AgentNotes/Active/` | strip | Working notes: briefs, coordination sheets, announcement drafts, hand-test checklists and investigations. None ships (Wayne, C3, 2026-11-22); design notes meant for contributors go in `Reference/` |
| `AgentNotes/2026-10-13-FND-72-Handoff.md` | strip | Session handoff |
| `AgentNotes/2026-09-15-FND-*.md` | strip | Session handoffs and design drafts for the View Options work (C3, 2026-11-22) |
| `AgentNotes/Release-6.0.0-beta.1.md` | strip | Release coordination record (C3, 2026-11-22) |
| `AgentNotes/Archive/` | strip | Closed decisions and dated snapshots of the private history |
| `AgentNotes/Assets/` | strip | 6 MB of icon master artwork; the shipped icons are in `Resources/` |
| `AgentNotes/Original Thoughts/` | strip | A March 2026 proposal that was never adopted |
| `AgentNotes/Contributors.numbers` | strip | The maintainer's working spreadsheet |
| `AgentNotes/FormStyleBrief.md` | strip | Superseded by the Forms section of CONTRIBUTING.md |
| `AgentNotes/Reference/Deferred-DECLARE-Conversions.md` | strip | A record of branches in the private history; done with (Wayne, 2026-12-01) |
| `AgentNotes/Reference/Fnd_SqNo-Rewrite-Constraints.md` | strip | Written for another project (Wayne, 2026-12-01) |
| `AgentNotes/Reference/2026-*.html` | strip | Design mockups for features that have shipped (Wayne, 2026-12-01) |
| `Release/Links/` | strip | Share links to the private betas (Wayne, 2026-12-01) |
| `Release/Notes/` | strip | Notes for one private beta; `UPGRADING.md` carries every release (Wayne, 2026-12-01) |
| `Documentation/Open-Source/` | strip | An older copy of `PROVENANCE.md`; the root copy is the current one (Wayne, 2026-12-01) |
| `AgentNotes/README.md` | keep | Indexes what ships and names the private archive for the rest |
| `AgentNotes/Reference/` | keep | Lookup material a contributor needs: parameter handling, Fnd_FCS classification, Fnd_SqNo constraints, the scheduler port guide |
| `.claude/` | strip | Claude Code launch and local settings |
| `.github/` | strip | Reserved for the runner workflow, which belongs to the development repository (none exists yet) |
| `.githooks/` | strip | Developer pre-commit hook |
| `.specstory/` | strip | Editor session history |
| `not res/` | strip | Source of the HTML documentation site, parked pending a redesign |
| `Signed/` | strip | Earlier signed DMGs and DMG Canvas templates, 22 MB of binaries |
| `Preferences/` | strip | A 4DPop XLIFF settings file, a developer preference |
| `Project/Foundation 6.4DProject - Shortcut.lnk` | strip | Windows shortcut |
| `Project/Foundation 6.4DProject symlink` | strip | Absolute symlink into the maintainer's home folder; dangling anywhere else |
| `Components/Hide (needs 20r7 or more)/` | strip | Parked 4D Macros component and its source zip; not a dependency |
| `AGENTS.md` | strip | Agent instructions |
| `CLAUDE.md` | strip | Agent instructions |
| `CODING-PREFERENCES.md` | strip | Developer coding preferences |
| `4D-Method-Writing-Guide.md` | strip | Developer guide |
| `PROJECT_GOALS.md` | strip | Internal planning |
| `CLAUDE.md` | strip-name | Agent instructions under `Project/Sources/` and `FPS/` |
| `Project/Sources/TableForms/Foundation-Input-Forms.md` | strip | Developer guidance for building input forms |
| `Release/NOTES-PENDING.md` | strip | Our capture list; `UPGRADING.md` is the host-facing document |
| `FPS/` | strip | Foundation Product Sales, the demo database, ships as its own repository (github.com/open4dshell/Foundation-Product-Sales, refreshed by `Release/Scripts/stage-fps.sh`); `f6/FPS` stays as the development and test host |
| `Project/Sources/Methods/Fnd_FCS_@` | keep | Build-time tooling; `__BuildComponent` needs it, and a clone can rebuild the component (Wayne, 2026-10-29) |
| `Project/Sources/Methods/__BuildComponent.4dm` | keep | Needed to build; as `Fnd_FCS_@` |
| `Project/Sources/Methods/Test_@` | keep | Unit tests; show contributors how a module is tested (Wayne, 2026-10-29) |
| `Toolkit/` | keep | Optional host utility methods (`Gen_*`) used by Guide chapter 6; not part of Foundation (Wayne, 2026-10-29). Was `HooksAndHosts/` until 2026-11-25, when the example SqNo hook and the `Fnd_Out` form were removed: the installer supplies both |
| `Documentation/Code/` | strip | PDF generator for the documentation approach being redesigned from scratch (Wayne, 2026-10-29) |
| `Artwork/logos/logo.svg`, `Artwork/logos/logo.png` | keep | The one scalable logo and its 1024 px render, for a README or a dialog (Wayne, 2026-11-01) |
| `Artwork/logos/Foundation (full).png` | strip | 2.4 MB full-size render; icon master, published as a release asset instead (Wayne, 2026-11-01) |
| `Artwork/logos/Foundation-icons.zip` | strip | 5.6 MB icon-master zip; release asset |
| `Artwork/logos/Foundation-original-embedded.svg` | strip | 1.9 MB master SVG; release asset |
| `Artwork/logos/Foundation.icns` | strip | icon master; release asset |
| `Artwork/logos/Foundation.ico` | strip | icon master; release asset |
| `Artwork/logos/preview.png` | strip | icon preview; release asset |
| `Artwork/Images/` | strip | Superseded 1x renderings nothing references, moved out of `Resources/` by FND-92; retina assets are a separate ticket (FND-97) (Wayne, 2026-11-01) |
| `Artwork/Fnd_Dlg_NoteIcon-cog-64.png` | keep | The cog kept for the default Note icon decision |
| `Development/` | keep | FCS data files (`commands.json`, command listings), kept out of `Resources/` so they are not built into the component (Wayne, 2026-10-29, FND-92) |
