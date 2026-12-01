# Fnd_FCS — what travels and what stays

Written 2026-08-23. Counts and folder contents are measured, not recalled.

Since then, `Fnd_FCS_ListToTextFile`, `Fnd_FCS_TrnsListToJSON`, `MethodExport` and
`_Testing` were deleted on 1 December 2026; the counts below are as measured in August.

## Why this exists

`Fnd_FCS` held **7** methods in May 2026 and **42** by 22 August. Fifteen of
those were the `#DECLARE` generator, scaffolding for a conversion campaign that
finished on 10 August; they were then deleted, leaving **26**.

The remaining 26 are not one thing. Some are general 4D development tooling that
four other projects already run; some build the Foundation component and can
mean nothing anywhere else. The prefix says nothing about which is which, and
renaming the prefix is not available — see *Why not rename* below.

## The devSync mechanism, and why folders are the answer

**devSync synchronises folders, and pairs them by name.** Every folder in the
Suppository of All Wisdom is a module: `apiCore`, `DevSync`, `Scheduler`,
`SharedObjects`, `Util`, `webCore`, `stubs_DoNotSync`, `Fnd_FCS`.

The hub's `Fnd_FCS` folder holds **18** entries — 16 `Fnd_FCS_*` plus
`Fnd_Test_Assert` and `Fnd_Test_End`. f6's `Fnd_FCS` folder holds **30**. The
difference is the whole problem: a transfer in either direction has to be
hand-picked, because the folder is a mixture.

So the fix is not a rename but a **split**. Put exactly the shared set in a
folder named `Fnd_FCS` on both sides, and everything Foundation-only in a folder
with a different name, which therefore never pairs. Promotion and demotion then
become what they should be: moving a file between two folders.

## The classification

**Revised 2026-11-25 (Wayne):** `Fnd_FCS_*` methods are never shared (`_Info`
excepted, as before). One that is useful in a host's own development is exposed
through a shared `Fnd_Dev_` wrapper, which works on the calling database. The
test runner is not yet host-aware. See `Guide/11-Developer-Tooling.md`.

**Note, 2026-11-25:** earlier the same day `Fnd_FCS_SchedStart`, `_SchedStop`,
`_CompilerCheck`, `_WriteDocumentation`, `_WriteClassDocumentation` and
`_ResizeDesignWindows` were made shared, revoking the original rule. None was
shared in any released build, so they went back to private and the new `Fnd_Dev`
module (`Fnd_Dev_SchedStart`, `_SchedStop`, `_CompilerCheck`,
`_WriteDocumentation` taking an options object, `_WriteClassDocumentation`,
`_ResizeDesignWindows`) is the host-facing surface. The `*` host parameters in
the `Fnd_FCS` methods stay.

### 1. Travels — already in the hub (14)

`CompilationPath` · `CompilerCheck` · `CompilerCheckOnErr` · `ParseParameterLine`
· `RequestEcho` · `ResizeDesignWindows` · `SchedRelaunch` · `SchedStart` ·
`SchedStop` · `TestRunner` · `TestRunnerOnErr` · `WriteClassDocumentation` ·
`WriteDocumentation` · `WriteFailedResult`

The scheduler, the compile action, the test action, the documentation generator.
Nothing in any of them is about Foundation.

### 2. Should travel — not shared yet (4)

| Method | Why it travels |
| --- | --- |
| `GetCommandNames` | reads the running 4D's command table; pure 4D |
| `CommandTableUpdate` | writes `Resources/commands.json`; every project hit by 4D's renames wants it |
| `DeleteSyntaxFile` | removes the IDE's `syntaxEN.json`; housekeeping |
| `ConfirmListExists` | "does this list exist in the toolbox"; no Foundation reference at all |

`GetCommandNames` and `CommandTableUpdate` are the pair worth moving first. They
are the antidote to the failure that deleted `Fnd_Gen_ProcessName` — 4D renaming
a command between releases — and every fleet project has that exposure.

### 3. Universal mechanism, Foundation wiring (4)

| Method | What ties it here | Cost to free |
| --- | --- | --- |
| `ToggleDeclarationBlocks` | **already generic** — scans method paths and finds blocks by marker line, no manifest. Ties are `Fnd_Gen_VersionCapabilities` and `Fnd_Text_StripSpaces` | two dependencies |
| `ToggleTypingBlock` | one hardcoded line, `$method_t:="Compiler_Fnd_MethodParameters"` | one parameter |
| `ListToTextFile` | calls `ConfirmListExists` only | nothing |
| `TrnsListToJSON` | calls `Fnd_Obj_SaveToFile` | one swap |

**A standing ruling covers two of these and should be re-examined rather than
silently overridden.** `suppository-porting-rules` records that *"the
typing/declaration toolchain and component-build machinery stay f6-only"*. That
was decided when the toolchain still included the fifteen-method generator. What
remains are two toggles that are mechanically project-agnostic. The ruling may
still be right — a host with no variadic methods has no use for them — but it
was made about a larger and different thing.

### 4. Stays in Foundation (4)

| Method | Why |
| --- | --- |
| `BuildComponent` | builds *the Foundation component* |
| `Constants` | creates *Foundation's* constants file |
| `SuggestRestart` | reached only from `Constants` |
| `DeveloperTools` | the startup bootstrap: the pattern is universal, the body is a list of Foundation-specific calls, and every project wants its own |

Plus the four non-`Fnd_FCS_` entries already filed in the folder:
`__BuildComponent`, `Compiler_DeleteThese`, `Compiler_Fnd_FCS`, `MethodExport`.

## The folders, applied 2026-08-23

| Folder | Holds | Syncs |
| --- | --- | --- |
| `Fnd_FCS` | groups 1 and 2, `Fnd_FCS_TestAssert`, `Fnd_FCS_TestEnd` and `Fnd_FCS_Info` — **21** | yes, pairs with the hub's `Fnd_FCS` |
| `Fnd_FCS_Local` | groups 3 and 4, plus `__BuildComponent`, `Compiler_DeleteThese`, `Compiler_Fnd_FCS` and `MethodExport` — **12** | no; the name does not pair |

A method's folder is recorded twice — in `folders.json` and in the `folder`
key of its own `//%attributes` line — and both have to agree. Three files had
no `folder` key at all before the split.

Two folders, not three. A "candidates" folder would be a third state to keep
straight for no gain: a method is either in the sync unit or it is not, and
promotion is a file move.

Note that adding group 2 to `Fnd_FCS` means those four propagate on the next
devSync. That is the intent, but it is a fleet event and belongs on the SUP
board with a devSync bump, not in a quiet commit.

## What the sync unit still needs from Foundation

Audited 2026-08-23 across all 22 methods in the `Fnd_FCS` folder. **No method in
the sync unit calls anything in `Fnd_FCS_Local`** — the split is clean. What
remains is 16 call sites on 9 Foundation methods, and the hub has already
solved most of them:

| f6 calls | From | Hub's adaptation |
| --- | --- | --- |
| `Fnd_Date_LocalTimestamp` | `CompilerCheck`, `SchedStart`, `TestRunner`, `WriteFailedResult` | `Util_timestampLocal` |
| `Fnd_Log_AddEntry` / `_Enable` / `_UseLog` | `SchedRelaunch`, `TestRunner` | one `LOG ADD ENTRY` |
| `Fnd_Date_ISOtoDate` / `_ISOtoTime` | `RequestEcho` | native `Date()` / `Time()` |
| `Fnd_Wnd_ToolbarHeight` | `ResizeDesignWindows` | dropped; the hub's copy has no `Fnd_` call |
| `Fnd_Text_StripSpaces` | `WriteClassDocumentation` | absent from the hub's copy |
| `Fnd_Shell_CommandWrapper` | `TestAssert`, `TestEnd` | `Call chain` direct — **irreducible here** |

The last one cannot be fixed on this side while f6 targets 20 LTS: command 1662
is `Get call chain` to 20 LTS and `Call chain` only from 20 R10, so f6 needs the
wrapper and the hub does not.

**A Foundation method may call into `Fnd_FCS`; `Fnd_FCS` must not be
published.** Ruled 2026-08-23, replacing the earlier and vaguer "nothing outside
FCS may call into it".

The build strips nothing — `Fnd_FCS_BuildComponent` excludes no methods, so
`Fnd_FCS_*` ships inside the built component. Being `invisible` and unshared it
never reaches a host, which is the property that actually matters. So
`Fnd_Pswd_Init` calling `Fnd_FCS_VersionCapabilities` is fine: both are internal
to the component.

The constraint is on the **published API**, not on calls. If a host ever needs
something FCS does, do not share the `Fnd_FCS_` method — give it a `Fnd_XXX_`
wrapper in the owning module and share that. Verified 2026-08-23: no shared
Foundation method reaches into FCS today, so no wrapper is needed yet. The four
callers are `Fnd_Pswd_Init`, `Fnd_Test_VersionCapabilities`, `_Testing` and
`__BuildComponent`, all private or scratch.

The one apparent exception is `Fnd_FCS_Info`, which is `shared`. That follows a
convention rather than breaking the rule: **all 33** `Fnd_XXX_Info` methods are
shared, and `Fnd_Gen_ComponentInfo` reaches them by building
`$component_t+"_Info"`. Whether `Fnd_FCS` should be the one module without a
published nameplate is open.

Note for anyone copying attributes between here and the hub: `shared` means
different things on the two sides. In the hub these are host methods and the
flag is inert; here Foundation is a component and `shared` genuinely publishes
to every host.

That ruling is what let `Fnd_FCS_VersionCapabilities` keep its name and its
folder. It had been renamed `Fnd_Gen_VersionCapabilities` on the older reading;
moving it out of the folder would have cost the sync unit two more dependencies,
for `.key` alone — the only property either caller reads.

## Drift to reconcile before any sync

Measured 2026-08-23 against the hub at `Suppository of All Wisdom`.

- **In sync** (differ only by the hub's "imported from Foundation 6" provenance
  line): `CompilationPath`, `SchedStop`, `TestRunnerOnErr`, `ParseParameterLine`.
- **Drifted**: `SchedStart` (35 lines), `TestRunner` (27), `ResizeDesignWindows`
  (10), `RequestEcho` (9), `SchedRelaunch`, `CompilerCheck`, `WriteFailedResult`
  (5 each), `WriteDocumentation`, `WriteClassDocumentation` (3 each). Much of it
  is the documented adaptation map — `Fnd_Date_LocalTimestamp` →
  `Util_timestampLocal`, the `Fnd_Log` trio → `LOG ADD ENTRY` — and the rest is
  f6 moving since the 16 August import.
- **In the hub, absent here**: `Fnd_FCS_Info` and `Fnd_FCS_Manifest`, the
  module's own metadata and installation report. If f6 is to be a devSync
  participant for this folder rather than only a source, it likely needs both.
- **The harness asymmetry, resolved 2026-08-23**: `Fnd_Test_Assert` and
  `Fnd_Test_End` sit in the hub's `Fnd_FCS` folder but f6's `Fnd_Test`. A method
  belongs to exactly one folder — measured, 807 entries and 807 unique — so it
  cannot be listed in both. Rather than move Foundation's harness out of
  `Fnd_Test`, f6 now carries a second, portable pair in `Fnd_FCS`:
  `Fnd_FCS_TestAssert` and `Fnd_FCS_TestEnd`.

  They are deliberately **not** copies. Foundation's pair writes through
  `Fnd_Log_UseLog` / `Fnd_Log_Enable` / `Fnd_Log_AddEntry`. The portable pair
  reaches the Logging component's `LOG ADD ENTRY` instead, and only when it is
  there:

  ```4d
      If (UTIL_CodeAvailable("Logging"))
          EXECUTE METHOD("LOG ADD ENTRY"; $result_v; New object(…); …)
      End if
  ```

  `EXECUTE METHOD` keeps the name out of the compile, so the method carries no
  dependency on the component. `UTIL_CodeAvailable` is the fleet's own test and
  every participant has it, which is why the guard is not
  `Fnd_Gen_ComponentAvailable`. `LOG ADD ENTRY` is a project method, not a
  command — 4D allows spaces in method names — which is what makes
  `EXECUTE METHOD` possible at all.

  The `Log Level` constants exist only where the component does, so the level
  travels as its number. From `Logging.xlf`: Default 0, Info 1, Warn 2, Error 4.

  Both keep the same `Storage.test` contract, so `Fnd_FCS_TestRunner` reads
  either without change, and neither matches its `Test_Fnd_@` / `Fnd_Test_@`
  sweep patterns.

  **The log is named `Fnd_FCS_Test`, and that is load-bearing.** Foundation's
  `Fnd_Log` owns `Data/Logs/Fnd_Test.txt`. Ask the Logging component for a log
  whose name another writer already holds and it drops the entry **silently** —
  no error, no file, nothing. Measured on 21.1: an entry named `zProbeLog`
  wrote, an identical one named `Fnd_Test` did not. It cost five probe rounds
  to find, so it is written down here.

  Declaring is all that is needed — `LOG DECLARE LOG` and then `LOG ADD ENTRY`.
  `LOG USE LOG` and `LOG ENABLE` are unnecessary on top of it.

  Note also that the component **buffers**: a log file can be several seconds
  behind the call, so a check made immediately after a run reads as a failure
  when it is not.

  **Whether anything is logged depends on the 4D version, not the code.** The
  component requires 20 R7 or later. Under 20.8 `COMPONENT LIST` reported eight
  components without it and the guard correctly suppressed everything; reopened
  under 21.1 it reports ten, `UTIL_CodeAvailable("Logging")` is True, and
  entries land. Either way the tally and the failure messages reach
  `schedulerResult.json` through `Storage.test`, which is the channel that
  matters.

  That leaves **one** adaptation-map line instead of four: the call chain.
  Command 1662 is `Get call chain` to 20 LTS and `Call chain` from 20 R10, so f6
  must go through `Fnd_Shell_CommandWrapper` while the hub, whose participants
  are all 20 R10 or later, calls `Call chain` directly.

  The cost, stated plainly: the `Fnd_FCS_` pair is not exercised by Foundation's
  own tests, which keep calling `Fnd_Test_Assert`. It earns its place only where
  the folder is synced.

## One porting hazard, created 2026-08-22

`Fnd_Gen_SilentError` became `shared` only on 22 August.
Participants carry the ~696-shared-method Foundation vintage that predates that,
where it is **private and unreachable from a host**.

`Fnd_FCS_SchedStart` in f6 now contains `ON ERR CALL("Fnd_Gen_SilentError")`.
The hub's copy has no error handling at all, so nothing is broken yet — but the
next time `SchedStart` syncs outward it will fail in every participant, silently.

Adaptation: use `Fnd_Gen_DummyMethod`, which *is* shared in the old vintage, or a
hub-local no-op. Add it to the standard adaptation map.

## Why not rename

Sixteen `Fnd_FCS_` methods live in the hub and were fleet-synced at devSync 13
(SUP-17, 19 August) across 4Vet, 4DTomorrow, altRest and Spanish Flashcards.
Changing the prefix is a coordinated migration with a devSync bump and a SUP
ticket, not a tidy-up. The folder split achieves the same separation and costs
nothing outside this project.

The observation that prompted it still stands and is worth recording: the
scheduler does not *construct* anything. It is an editor-to-4D bridge that runs
while you work. `FCS` covers it only loosely.
