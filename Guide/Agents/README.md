# Start here: an AI agent in a Foundation database

You have been pointed at this Guide to work in a 4D database that runs on
Foundation 6. Before your first task there, set the database up for agent
work. Do each step in order. Each one ends in a check: do not go on until it
passes.

## 1. Find the Foundation this database runs

Look in the database's `Components/` folder (or in `Project/Sources/dependencies.json`, which may name it elsewhere). Foundation arrives in one of two forms:

| Form | What is there | Its Guide, Toolkit and method reference |
|---|---|---|
| **Built** | `Foundation.4dbase` | `Documentation/Guide/`, `Documentation/Toolkit/` and `Documentation/Methods/` inside it, under `Contents/` (a 4D 20 LTS build may have them at the top of the bundle instead) |
| **Source** | a link to `Foundation 6.4DProject` | follow the link; `Guide/`, `Toolkit/` and `Documentation/Methods/` are at the root of that project, beside its `Project/` folder |

The version is `CFBundleShortVersionString` in the component's
`Resources/InfoPlist.json`, beside `Documentation/`.

**Check:** you have the path to a `Guide/` folder and a `Methods/` folder
belonging to **this** component, and its version. From now on, read the Guide
there, not on GitHub: the copy beside the component matches the code it is
running. A built component with no `Documentation/Guide/` is older than 6.1. Use
the Guide at <https://github.com/open4dshell/Foundation-Shell/tree/main/Guide>
and tell the developer it may describe methods their build does not have.

## 2. Install the agent instructions

The Guide's `Agents/Host-AGENTS.md` is a template for the database's own
`AGENTS.md`.

- **No `AGENTS.md` at the database root:** copy the template there as
  `AGENTS.md`. For Claude Code, also add a `CLAUDE.md` containing the single
  line `@AGENTS.md`, unless a `CLAUDE.md` already exists, in which case add that
  line to it.
- **An `AGENTS.md` already there:** add the template's sections after the
  existing ones, without the developer's note at the top. Where an existing rule
  contradicts the template, keep both and list the contradiction for the
  developer to settle.

Then fill in the template:

- The heading: the database's name. It is the `DatabaseName` given to
  `Fnd_Gen_SetDatabaseInfo` in `Fnd_Hook_Shell_Setup`; failing that, the name of
  the `.4DProject` file.
- The 4D version: ask the developer, or read `v4D` from a compile-check result
  (step 4). The project files do not record it.
- The component path: the folder you found in step 1.
- Delete the developer's note.

**Check:** `AGENTS.md` has no `<angle-bracket>` placeholders left, and every
path in it exists.

## 3. Bring in what the work needs from the Toolkit

The Guide's `Toolkit/` holds host-side project methods. Chapter 6, *Files in
`Toolkit/`*, says what each does. Copy only those your task needs. For input
forms that is `Gen_FormCheck`, plus `Gen_IO_DisplayParent`, `Gen_WindowTitle`
and `Gen_GetFieldPtr_Name` when the forms have clickable parent fields or
custom window titles.

For each one: copy it into `Project/Sources/Methods/`, mark it shared if it is
to run under the watcher (`Gen_FormCheck` must be), type its parameters in the
database's `Compiler_*` method, and register it in `Project/Sources/folders.json`.

**Check:** each copied method is listed in `folders.json`.

## 4. Make sure you can compile

You need the compile-check watcher, which is `Fnd_Dev_SchedStart` (Guide
chapter 11, *In a database that uses Foundation*).

- If the database's `On Startup` method does not call `Fnd_Dev_SchedStart`, add
  that call after `Fnd_Shell_OnStartup`.
- Add `Resources/schedulerRequest.json` and `Resources/schedulerResult.json` to
  `.gitignore`.
- The database must be open in 4D, interpreted, for the watcher to run. After
  adding the call, ask the developer to restart it.

Write `{"action": "compile"}` to `Resources/schedulerRequest.json` and read
`Resources/schedulerResult.json`. If no result appears within about 15
seconds, the database is not open or the watcher is not running: say so and
stop. Do not keep waiting.

**Check:** the result has `errorCount` 0, and you have its `v4D` for the
`AGENTS.md`. If there are errors before you have changed anything, they belong
to the developer: report them and stop.

## 5. Tell the developer what you did

List the files you added or changed, the contradictions from step 2, and
anything you could not do. Then start the task, following the new
`AGENTS.md`.
