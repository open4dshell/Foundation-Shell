# AgentNotes

Working notes for Foundation's modernisation: the *why* behind the code. The
*how* is in `CONTRIBUTING.md` and the `CLAUDE.md` files beside the source;
the *what* a host developer needs is in `Guide/`.

Nothing here is required reading. Use it as lookup when a design question comes
up.

## What is here

| Document | Read it when |
|---|---|
| [4D parameter handling](Reference/4D-Parameter-Handling-Rationale.md) | writing or changing a method signature: why inputs stay read-only, how to default a missing optional |
| [Fnd_FCS classification](Reference/Fnd_FCS-Classification.md) | adding to or removing from `Fnd_FCS`, the build-time tooling that must stay removable |
| [Scheduler port guide](Reference/Scheduler-Port-Guide.md) | taking the compile-check and test watcher to another project |
| [Several windows in one worker](Reference/Worker-Hosted-Windows-Design.md) | a host opens all its windows from one worker process: what Foundation's per-process window state would need to change (a what-if, not built) |
| [Window class sketch](Reference/Wnd-Class-Sketch.md) | the unfinished `_wnd_sketch` window builder, removed from Classes/ before rc.1; starting point for FND-114 |

## Where the rules ended up

Things that began as notes here are now kept where they are enforced:

- method headers, variadic declaration blocks, tests: `Project/Sources/Methods/CLAUDE.md` and `CONTRIBUTING.md`
- the form house style: `Project/Sources/Forms/CLAUDE.md` and `CONTRIBUTING.md`
- the release process: `Release/README.md`

## The private archive

This folder is a subset. The development history before 1 December 2026,
with every brief, status sheet, dated verification, handover and the icon
master artwork, is in the private repository that Foundation 6 was built in, kept read-only.
Nothing a contributor needs is only there; if you find otherwise, open an
Issue and it can be moved across.

## Adding a note

- Something you will need to look up again, or a design or measurement that
  explains code: `Reference/`, with a folder and a `README.md` if it has more
  than one file.
- Working notes (briefs, status sheets, checklists, investigations in
  progress): `Active/`. They are not published.
- Add a row to the table above at the same time, or it will not be found.
