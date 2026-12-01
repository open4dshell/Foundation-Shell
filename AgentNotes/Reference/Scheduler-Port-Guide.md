# Porting the compile-check and test scheduler to another project

Written 2026-08-11. The method list is a dependency trace, not a recollection.

## What it is

A watcher process polls a request file, dispatches on its `action`, and writes a
result file. It lets an agent outside 4D — or a script, or CI — ask a running 4D
to compile-check the project or run methods, and read the answer, with no IDE
interaction.

```
    <Resources>/schedulerRequest.json     you write this
    <Resources>/schedulerResult.json      4D writes this
```

```json
    { "action": "compile" }
    { "action": "test", "filter": "Test_@" }
    { "action": "test", "method": "MyMethod", "parameters": [{"silent": true}] }
    { "action": "relaunch" }
```

## What to copy — 12 methods

**The scheduler itself (4).** `Fnd_FCS_SchedStart` is the watcher loop: it polls
every 5 seconds, deletes the request before dispatching so a relaunch cannot
re-run it, and keeps its state in `Storage.sched`. `Fnd_FCS_SchedStop` sets
`Storage.sched.quitNow`. `Fnd_FCS_SchedRelaunch` restarts the watcher, which is
the only way an edit to `SchedStart` itself takes effect. `Fnd_FCS_RequestEcho`
answers the client's claimed version and request time in every result, which is
what makes a stale result detectable.

**The compile action (3).** `Fnd_FCS_CompilerCheck` does `RELOAD PROJECT` and
then `Compile project` with an **empty `targets` collection** — that empty
collection is what makes it a syntax check rather than a full compile.
`Fnd_FCS_CompilerCheckOnErr` and `Fnd_FCS_WriteFailedResult` guarantee a result
file exists even when the compile dies, so a client never waits forever.

**The test action (2).** `Fnd_FCS_TestRunner` runs methods named by `method`,
`methods` or `filter`, passing up to five parameters, and tallies assertions.
`Fnd_FCS_TestRunnerOnErr` records an error against the method rather than
stopping the run.

**The assertion harness (2).** `Fnd_Test_Assert` and `Fnd_Test_End`.

**Diagnostics (1).** `Fnd_FCS_CompilationPath` reads `compilation_path` out of
`settings.4DSettings` and reports it in the payload. Worth keeping: a result
without it cannot be compared with any other, because the same source gives
wildly different counts at different paths.

## What they need from outside — and what to do about it

Only six methods, and four of them are optional.

| needed by | method | what to do |
| --- | --- | --- |
| SchedStart, CompilerCheck, WriteFailedResult, TestRunner | `Fnd_Date_LocalTimestamp` | **copy it** — 43 lines, calls nothing |
| RequestEcho | `Fnd_Date_ISOtoDate`, `Fnd_Date_ISOtoTime` | **copy them**, plus `Fnd_Date_YearMonthDayToDate` which ISOtoDate calls |
| SchedRelaunch, TestRunner, Test_Assert, Test_End | `Fnd_Log_AddEntry`, `Fnd_Log_Enable`, `Fnd_Log_UseLog` | **optional** — the durable record of a test run. Drop the calls, or point them at your own logging |
| Test_Assert, Test_End | `Fnd_Shell_CommandWrapper` | **replaceable** — it exists only because `Get call chain` was renamed between versions. Targeting 20+, call `Get call chain` directly |

So: **12 core + 4 date helpers**, and the logging and wrapper calls edited out
or redirected. Nothing else of Foundation comes with it, despite a naive
dependency trace suggesting 320 methods — that figure is the logging path
reaching `Fnd_Init` and from there most of the component.

## Wiring it up

1. Rename to the target project's prefix. Nothing depends on the names but
   `SchedRelaunch`, which names the watcher's process.
2. Call `SchedStart` from **`On Startup`**. It refuses to run compiled, so it is
   inert in a deployed build.
3. The request and result files live in the project's Resources folder. Add both
   to `.gitignore` — they are rewritten on every tick.
4. Register every copied method in `folders.json`, or the IDE will not group them.

## Four things that will bite

**`RELOAD PROJECT` is not thread-safe** and must not run preemptively — so
`CompilerCheck` cannot be `"preemptive":"capable"`. It is also what makes
externally edited `.4dm` files visible, so an agent editing files outside 4D
needs it before every check.

**It does not reload components.** 4D loads those at startup only. If the
project under test hosts a component you are also editing, both applications
need restarting; the reload does nothing for it.

**A modal dialog hangs the whole thing.** Anything run through the test action
runs in a unique named process, so an `ALERT` blocks it and every later test
request is then silently not dispatched — no log line, no result — while compile
actions keep answering normally. If a test action leaves no result *and* no log
entry, look at the 4D screen before reading the code. Always pass a silent flag
to anything that might report.

**Editing `CompilerCheck` itself takes two runs to take effect**, because its
body is loaded before its own `RELOAD PROJECT`. Editing `SchedStart` needs a
`relaunch`.

## Publishing requests on Windows

Use `Resources/Send-SchedulerRequest.ps1` with an explicit `-ResourcesPath`
(`FPS/Resources` for FPS) and `-RequestJson`. It writes a unique temporary file
in that directory, closes it, then renames it to schedulerRequest.json without
overwriting an existing request. Do not stream JSON directly into the watched
filename: the watcher can read it before writing finishes, then fail to delete
it because the writer's handle does not permit deletion (Windows error 32).

This publication rule does not change the 4D scheduler or its request format.
It prevents the sender's open-handle race; it does not exclude antivirus or
other processes from temporarily locking a published file. Never overwrite a
pending request or replay an unresolved test without checking its state.

## Interpreting results

`syntaxCheckDone` means `Compile project` finished, not that the code is clean —
it returned true alongside 1393 errors once. **Trust `errorCount`.** Warning
text is never in the payload; a full compilation writes it to
`Data/Logs/<project>_errors.xml`, and a syntax check does not, so check that
file's timestamp before reading anything into it.

Send `expectedVersion` on every request and believe `versionMatch: false` over
your own assumption about which 4D answered — with several versions installed,
whichever watcher polls first takes the request, and there is no way to address
a particular one.
