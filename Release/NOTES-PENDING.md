# Pending upgrade notes — capture list

Things a host developer will need to be told, noticed while building them.

This is **ours**, not theirs. `UPGRADING.md` is host-facing and describes only
what exists; this file holds items that are decided but unbuilt, or built but not
yet written up. Step 3 of `README.md` drains this list into `UPGRADING.md` at
release time, and an item leaves here only when it lands there.

Add an item the moment you decide something a host will have to act on. The cost
of a redundant line here is nothing; the cost of reconstructing it from six weeks
of commit messages is a morning, and the cost of missing it is someone else's
database.

Keep each item short and say what the host developer must *do*.

End each built item with a **For users:** line: what the people using a host
application will notice, in their words, or `none`. Step 3 of `README.md` drains
those lines into `USAGE-NOTES.md`, as the rest goes into `UPGRADING.md`.

---

## Decided, not yet built

### Foundation stops storing data in the host's 4D lists

`Fnd_VS` and `Fnd_Loc` move to JSON files. Design in
the maintainer's working notes (unpublished).

The notes must carry:

* **A conversion runs on first use against an existing Foundation 5/6 host, and
  it asks first.** Say what the prompt looks like and that declining is
  remembered.
* **Nothing is destroyed.** The old lists are read, never written, renamed or
  removed. Rollback is deleting the new files.
* **Which route applies, and the preparation each needs.** A project-format host
  converts itself. A binary or built host cannot — the developer runs a supplied
  method inside the host instead, or converts the structure to project format
  first. This is the part that must be read *before* upgrading, not after.
* **Where the files land**: read-only defaults in the host's `<lang>.lproj`,
  writable overrides beside `Fnd_Pref_Path`.
* **What is reported rather than converted**: a `Loc_` triple whose three lists
  differ in length is a pre-existing misalignment and is skipped, not guessed at.
  The developer has to fix those by hand, and will want to know why.

### For us, carried forward from the beta.4 drain

* Run `Release/Scripts/build-hostforms.sh` whenever a host form changes in FPS and at
  every Prepare; it rebuilds `HostForms.zip` and maintains `HostFormHashes.json`
  (`--history <refs>` adds earlier releases' hashes).
* Run `Release/Scripts/build-hooktemplates.py <release>` (for example `6.0.0-rc.1`)
  whenever a hook template in `Fnd_Gen_HookTemplate` changes and at every Prepare, before
  tagging: it records the working tree's templates under that release and
  every `v6.0.0-*` tag's in `HookTemplates.json`. `Test_Fnd_Gen_Hook` fails if the
  archive's current templates drift from the method's.
* Add an entry to `Resources/Fnd_Shell_Installer/changes.json` at every Prepare (newest
  first, a few host-facing sentences, English only). An entry whose `version` does not
  match the release leaves the section out of the installer page.
* Foundation's own colour scheme must stay "inherited"; `check-buildsettings.sh` fails
  otherwise.
* Binary hosts are judged for table upgrades by the primary key alone; the upgrade has
  been run in FPS only.

### An upgrade README in each DMG (6.0)

Ruled 2026-11-15: when nothing is missing, the installer goes on rewriting an
out-of-date `Fnd_Host_` or compiler method without asking, and each 6.0 upgrade
DMG carries a README saying so. Built 2026-11-22: `Release/InstructionSheet/README.md`,
listed in all eight DMG Canvas documents.

### `Fnd_Out_AutomaticAlternate` (6.1, FND-112)

Ruled 2026-12-02. A Foundation constant (Integer, -67) for 4D's automatic
alternate row colour, which 4D reads back as -67 but names nowhere. A host whose
output form predates 6.0.0 (fixed light-blue alternate rows) switches every list
to the scheme's own shade in one line in `Fnd_Hook_Shell_Setup`, without editing
the form: `Fnd_Out_Default(Fnd_Out_AltFill; Fnd_Out_AutomaticAlternate)`. Goes in
`Resources/Foundation Constants.xlf` beside `Fnd_Out_AltFill`; the Guide 05
dark-mode paragraph gains that line. Before building: re-measure -67 on 21 (it
was measured on 20 LTS only). Test in FPS with a form set to a fixed alternate
colour, in the dark scheme.

## Built, not yet in UPGRADING

### A build number with the version (FND-137)

Each released build carries a build number and commit (for example "build 72 (ab12cd34)"). It
shows on the About box's Foundation tab, in the component's Get Info string, and is returned
by `Fnd_Info("build")`. Nothing for the host to do.

**For users:** none (the About box shows the build; nothing to explain).

### A shutdown log when a quit stalls (FND-134)

The shutdown log is off by default. A host turns it on with `Fnd_Shell_ShutdownLogEnable(True)`,
for example in `Fnd_Hook_Shell_Startup`. Each quit attempt then writes
`Fnd_Shell Shutdown (<date and time>).txt` to the host's Logs folder: each stage of the quit, a
table of the processes running, and every 3 seconds the windows or processes it is still waiting
for. At the 30-second timeout it names every process left. The files accumulate (one per
attempt) until the host deletes them.

**For users:** none.

### A modern toolbar, as an alternative to the classic one (FND-97)

Tried on screen in the demo host on 20 LTS and 21 R5, on the Mac in light and dark mode,
and on Windows.

* **The classic toolbar is unchanged.** A host that does nothing keeps it.
* **The installer stores both toolbars** as host forms, `Fnd_Tlbr_ToolbarClassic` and
  `Fnd_Tlbr_ToolbarModern`, and installs `Fnd_Tlbr_Toolbar` as a copy of the classic.
* **`Fnd_Dev_ToolbarMode("modern")` or `("classic")` switches** by replacing
  `Fnd_Tlbr_Toolbar` with a copy of the stored form, in an interpreted database, without
  quitting. Forms that inherit the toolbar need no edit. If `Fnd_Tlbr_Toolbar` has
  changes its stored form lacks, the developer chooses to save them into it or discard
  them; asking for the mode already in use restores a fresh copy. Windows already open
  keep their toolbar until reopened.
* **Users choose the toolbar's look in View Options.** The palette has a new Toolbar
  Appearance section (icon set, buttons, colouring, background and the colour scheme),
  applied to every open window at once and saved for each user, overriding the
  developer's `Fnd_Tlbr_Appearance` settings; Reset returns to them.
* **View Options is restyled after the macOS view palettes**: a white panel (dark in dark
  mode), sections divided by a rule, and disclosure triangles on Toolbar Appearance and
  List Appearance, whose open or closed state is kept for each user. A closed section
  gives its height to the column list.
* **`Fnd_Out_ViewOptionsShow(part{; show})`** hides the palette
  (`Fnd_Out_ViewOptionsPanel`; its Select menu item is then left out) or its Toolbar
  Appearance section (`Fnd_Out_ViewOptionsToolbar`). Call it at startup.
* **Three icon sets ship inside Foundation**: Modern (Lucide, the default), Modern Light
  (Phosphor) and Classic (the Harmony icons in the modern format, with the 32-pixel
  pictures upscaled for @2x; no dark versions except Fess). They cover every classic
  `Fnd_Bttn_` name. A set is sharpest, and follows dark mode, once installed in the
  host at `Resources/Foundation/Toolbar/<set>/`: the installer now shows each set in a tab
  of examples (light and dark, 1x and 2x, each button style and background), with a box
  for each, and `Fnd_Dev_ToolbarIcons` installs a set, or chosen icons, at any time.
* **A button can use its own set**: a trailing optional parameter on
  `Fnd_Tlbr_Button_Add`, `Fnd_Tlbr_Button_Insert` and `Fnd_Tlbr_Button_Icon`, for
  example `Fnd_Tlbr_Button_Add("btn"; "Label"; "Fnd_Bttn_Star"; "Method"; "";
  Fnd_Tlbr_IconsClassic)`.
* **`Fnd_Tlbr_Appearance` sets the look**, once, at startup, with constants:
  `Fnd_Tlbr_Background` (Auto, Lighter, Darker, Clear), `Fnd_Tlbr_Buttons` (Plain,
  Round), `Fnd_Tlbr_Colour` (Single, Tinted; Classic ignores it) and `Fnd_Tlbr_Icons`
  (Lucide, Phosphor, Classic).
* **A Foundation icon is looked for in this order:** a modern picture of the same name
  in the alternative picture folder (`Fnd_Bttn_AlternativePicturePath`, when it is
  inside the host's Resources folder), the host's copy of the set, Foundation's copy,
  then the classic picture. Icons of the host's own, such as 4Vet's, keep their classic
  pictures until modern ones are added. A modern picture is four frames, top to bottom,
  normal, clicked, rollover and disabled, with optional `@2x`, `_dark` and `@2x_dark`
  files. A host icon not named `Fnd_Bttn_` goes in `Resources/Foundation/Toolbar/<name>.png`.
* **About box:** Lucide and Phosphor are credited; each set's licence ships with it.

**For users:** in `USAGE-NOTES.md` 6.1.0-beta.1: Choosing the toolbar's look, A tidier View
Options palette, New toolbar icons.

### Fit Column Widths and spare width in lists (Fnd_Out, for 4Vet)

* **Select > Fit Column Widths** (Cmd-Option-R), also a button on the View Options
  Columns page, sizes each visible column to its title and the first three screens of
  rows, at most two-fifths of the list; picture columns keep theirs. A host can call
  `Fnd_Out_FitColumns({pages})`.
* **New list setting, spare width** (`Fnd_Out_SpareWidth`, values `Fnd_Out_SpareNone`,
  `Fnd_Out_SpareLast`, `Fnd_Out_SpareText`): where the width left over goes. Carried by
  layouts, defaults and the palette; the default, none, is the 6.0 behaviour.
* A saved width that overflows the list goes back to the declared width, and a user's
  saved column order and widths are dropped when the developer's Standard columns have
  changed.
* `Fnd_Out_SearchRun` now passes a cleared search box to `Fnd_Hook_Out_Search` as well, so
  a host filter survives clearing it. The hook template changed: rerun the hook review.

Nothing to do unless you want the spare-width default or your own Fit command.

**For users:** in `USAGE-NOTES.md` 6.1.0-beta.1: Fit Column Widths, Where the spare width
goes, Column widths that no longer fit.

### Other changes since 6.0.0

Drained into `UPGRADING.md` for 6.0.0-beta.4 on 2026-11-22, the FND-103 item into the
6.0.0-rc.1 section on 2026-11-23, the fixes of 24 to 26 November at the rc.1 Prepare on
2026-11-26, and everything built since (the right-click menu, the hook review window,
FND-126, choice lists, `Fnd_Dev_HookReview`, Fnd_Incl, installer-only hosts compiling, the
staged Shell hooks, the toolbar's shortcut buttons, the Sort refresh) into the 6.0.0
section at the 6.0.0 Prepare on 2026-12-01. Since then:

* **Code-editor macros come with Foundation (Additive).** The component now
  carries a `Macros v2` folder, so a host's Code Editor gains `PHead_f`,
  `FHead_f`, `OHead_f`, `FMHead_f`, `CHead_f`, `CodeModif_f`, `AutoStart_f`,
  `AutoWindow_f`, `AccessStorage_f` and `AccessSingleton_f`, dated YYYY-MM-DD.
  The `_f` suffix keeps them apart from same-named macros in the developer's
  own `Macros v2` folder. Nothing to do. Optional: to get a header on every new
  method, copy `Resources/Fnd_Macros/Fnd AutoHeader.xml` from the component
  into a `Macros v2` folder (the README beside it says where; in the shared 4D
  folder it also fires in projects without Foundation, and fails there).
  `AccessSingleton_f` writes a shared singleton, so it needs 4D 20 R5 or later.
  New shared method `Fnd_Dev_Macro`, called by the macros rather than by hosts.
  Before UPGRADING: a real build must have run `Fnd_FCS_BuildAddMacros`, and
  the AutoHeader macro must have been tested.
* **New shared method `Fnd_List_SetLoadedList` (Additive).** The list editor now
  gets a host list's reference back through it, called from a formula Foundation
  runs in the host, instead of through a pointer to a component process variable.
  Hosts call nothing new and need do nothing; it is shared only so the host's
  formula can reach it. FND-103, 2026-12-02.
* **More shared methods can be called from preemptive processes (Additive).** 72 more
  shared methods are marked "can be run in preemptive processes", including all of
  `Fnd_Text`, most of `Fnd_Date`, and the `Fnd_Gen` database information and quitting
  methods. Nothing to do. A host method that calls only these can now be marked capable
  too. A preemptive process may be the first to call Foundation: the setup that is not
  thread-safe runs in a short-lived cooperative process, and the caller waits for it.
  Run in a compiled FPS on 20 LTS. Not run on 4D Server (Wayne, 2026-12-08: not needed). 2026-12-07.
* **Logging can be called from preemptive processes (Additive).** The shared `Fnd_Log`
  methods, `Fnd_Gen_BugAlert` and `Fnd_Gen_BugAlert2` are marked "can be run in preemptive
  processes". In a compiled host the log writer and its timer now run preemptively. The
  bug alert window still opens in the cooperative UI worker. Nothing to do. Run in a
  compiled FPS on 20 LTS. Not run on 4D Server (Wayne, 2026-12-08: not needed). 2026-12-07.
* **A log archive could be lost (Fixed).** With `Fnd_Log_MaximumSize` set, a log that
  passed the limit twice within one second gave both archives the same name, and the
  second replaced the first. The second is now named `… (2026-12-07T181713-2).txt.zip`.
  Present in 6.0.0. 2026-12-07.
* **Most of Foundation that has no window can be called from preemptive processes
  (Additive).** With the two items above, 275 of the 692 shared methods are marked "can be
  run in preemptive processes"; 6.0.0 had 7.
  - Every shared method: `Fnd_Data`, `Fnd_Ext`, `Fnd_File`, `Fnd_Info`, `Fnd_Log`, `Fnd_Obj`,
    `Fnd_RegG`, `Fnd_SVG`, `Fnd_Tbl`, `Fnd_Test`, `Fnd_Text`.
  - All but the one or two that need a cooperative process: `Fnd_Msg` (not
    `BackgroundProcess`), `Fnd_Pref` (not `Display`, `Editor`), `Fnd_Prnt` (not
    `LabelEditor`, `QuickReportEditor`), `Fnd_Pswd` (not `BulletEntry`, `GeneratorDialog`),
    `Fnd_Reltd` (not `ShowSet`), `Fnd_Sort` (not `Display`, `OrderByEditor`), `Fnd_SqNo` (not
    `Editor`, `EditGroup`), `Fnd_VS` (not `CreateNameLists`, `zProbeHostLists`).
  - Most: `Fnd_Date` apart from the calendar and entry filter, `Fnd_Reg` apart from its
    dialogs, `Fnd_Gen` apart from its form, menu and host-method writing methods.
  - Some: the `Fnd_Shell` and `Fnd_Loc` lookups.
  - Cooperative: everything else, which is windows, lists, menus, toolbars and dialogs.

  Nothing to do. To know:
  - Hooks always run cooperatively, so they need no marking.
  - An alert raised by a preemptive process opens in a cooperative one, and the caller waits
    until it is dismissed. Do not raise one inside a `Use` block.
  - Outside a trigger, a preemptive process must pass `Fnd_SqNo_SetRecordID` its table.
  - A preemptive process must pass `Fnd_Pref_SetWindow` its coordinates.
  - `Fnd_SqNo`'s warning about a sequence number now has the standard alert icon.

  Run headless in a compiled copy of FPS on 20 LTS, 20 R, 21 LTS and 21 R. By hand in a compiled
  FPS on 20 LTS (Wayne, at `e783b65`) and on 21 R (Wayne, 2026-12-10: an alert raised by a
  preemptive process, the Sort window, the print editors, window positions, quitting). 2026-12-08.
* **A damaged preferences file from before 6.0 stopped the database opening (Fixed).** A
  broken `.plist` or `.xml` preferences file put the error handler into an endless loop at
  startup. Present in 6.0.0. 2026-12-08.
* **A preference could be replaced by its default at startup (Fixed).** A process that
  asked for a preference while another was still reading the preferences file could miss
  the value and store its default over it. Present in 6.0.0. 2026-12-08.

**For users** (the items above): in `USAGE-NOTES.md` 6.1.0-beta.1, Fixes (the two
preferences fixes); the rest, none.

## For the release, not for UPGRADING

Site work that FND-105 needs at release, beyond the usual rebuilds in the site
repository's agent instructions:

* **`foundation/install/index.html`** was generated once from
  `Resources/Fnd_Shell_Installer/strings.json` and `Fnd_Gen_InstallerItems`.
  Regenerate it if either has changed since 2026-11-15, and decide whether it
  joins the tab bar.
* **Getting started** (`foundation/start/index.html`): the Install step must
  name `Fnd_Shell_Installer` and link to `/install/`.
* **Rebuild the guide** from `Guide/03-starting-fresh.md`, which now describes
  the installer.
* **`Release/InstructionSheet/Installing Foundation.pdf`**'s links resolve only
  once the site is deployed (the DMGs already carry it).
