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

Nothing at present. Drained into `UPGRADING.md` for 6.1.0-beta.1, and the For-users
lines into `USAGE-NOTES.md`, at the 6.1.0-beta.1 set-version step on 2026-12-12: the
build number, the shutdown log, the modern toolbar, Fit Column Widths and spare width,
the cleared-search hook change, the macros, `Fnd_List_SetLoadedList`, the preemptive
work, the log-archive fix and the two preferences fixes. Earlier drains are recorded in
the `UPGRADING.md` sections they went into.

### `Fnd_Dev_Configurator` (6.1)

A dialog for configuring or reinstalling Foundation's options in your database after the
installer has run. Type `Fnd_Dev_Configurator` into any method, or `aaa_Test`, and run it; it is
invisible, so it is not in the Execute Method list. Interpreted only. Tick items with Add to
Install, then Install: host forms (your copies are replaced, after being saved in
`Foundation Backups/Host forms <date>`), the On Startup and On Exit database methods (offered only
when you lack one), the toolbar mode, the toolbar icon sets, and a reset of your own Foundation
preferences (window positions, list layouts and columns, toolbar appearance). Hook methods opens the
review window. Toolbar icon converter opens a window where you drop PNG pictures or folders from the
Finder: pictures are grouped into icons by name (one icon in several sizes becomes one row), you edit
the name, see Round and Plain previews in light and dark, and Convert writes the twelve modern toolbar
files of each ticked icon into `Resources/Foundation/Toolbar`, replacing existing ones only where
Replace is ticked. If your database sets its own toolbar picture folder with
`Fnd_Bttn_AlternativePicturePath`, the converter opens with those `_a`/`_b` pictures loaded (rows
already converted are unticked and marked), and its Configurator page says how many are not yet
converted. Hand-made dark pictures named `<name>_dark_a.png` and `<name>_dark_b.png` (or `<name>_dark.png`)
beside the normal ones are used for the `_dark` and `@2x_dark` files, and a Warnings column flags an icon
whose source would be enlarged by more than 25% for some strip. The installer's page now ends with a line pointing here. The database methods
come with a restart; the dialog offers one.
**For users:** none.

### `Fnd_Dev_ToolbarIconsConvert` (6.1)

Turns the host's own classic toolbar pictures (`<name>_a.png` and `_b.png`) into modern
Round, Plain and Small strips with @2x and dark versions, written to
`Resources/Foundation/Toolbar/`, where the modern toolbar finds them. Call it from a
host method; with no parameter it reads Foundation's alternative picture folder.
**For users:** the host's own toolbar icons look sharp, and follow dark mode and the
chosen button style.

### `Fnd_Slct`: the Select record picker (6.1, #1)

The old optional Select add-on is now part of Foundation as `Fnd_Slct`. Call
`Fnd_Slct_Record(->[Table] {; "Empty" | "Current" | "All" | set name {; allowSearch {; allowNew}}})`;
it shows a sheet listing the records and returns the chosen record's number (the record is
then current, alone in its selection), `New record` if the user clicked New, or
`No current record` on Cancel. Describe the dialog just before the call, in the same way
as a Fnd_Out list: `Fnd_Slct_Table(->[Table])` starts a fresh definition (it also takes a table
name or number), then `Fnd_Slct_AddField(field {; width {; header {; alignment {; format}}}})`
adds a column, as `Fnd_Out_AddField` does. The field is a pointer to a field of the table, a
pointer to a field of another table (reached through the one direct to-one relation to it, so
`->[Owner]Full_Name` becomes `Owner.Full_Name`; with none or several, a bug alert says to pass
a path), an attribute path as text, or an `fo_*` column object. `Fnd_Slct_Sort(2; -1)` sets the
opening sort by column number, negative for descending. `Fnd_Slct_AddSearchField` limits the
search box to the fields given (default: every text column), `Fnd_Slct_SearchHint(hint {;
tooltip})` sets its grey text and help tip, and `Fnd_Slct_FormText(heading {; explanation})`
sets, and with no parameter returns, the two lines of text; `Fnd_Slct_Icon` sets the icon. Without
any of these, the dialog shows the first two fields after the primary key. Everything declared
is forgotten when the dialog closes, whatever the outcome (the icon, the window's rectangle
and `Fnd_Slct_HideControls` stay), as the old component did. `Fnd_Slct_SetFields(->[Table];
field; ...)` and `Fnd_Slct_SetFormText` remain, as shorthand for `Fnd_Slct_Table` with
`Fnd_Slct_AddField`, and for `Fnd_Slct_FormText`. `Fnd_Slct_FitColumns({pages})` is shared, as
`Fnd_Out_FitColumns` is; outside the Select dialog it does nothing. `Fnd_Gen_TablePointer`
turns a pointer, a table name (any case) or a table number into a table pointer. **A host that
used the old Select component renames its calls from `SLCT_*` to `Fnd_Slct_*`**; there are no
`SLCT_*` names in Foundation.
`allowSearch` shows a Find button, which opens Foundation's Find dialog (or your
`Fnd_Hook_Shell_Find`) for the table. `Fnd_Slct_HideControls` is kept but does nothing.
**For users:** in the list for choosing a related record (a contact for an invoice, say),
typing jumps to the first match in the sorted column, the search box at the top right
narrows the list to rows with the text in any column, clicking a header sorts, and
Command-Option-R [Ctrl-Alt-R] fits the columns to their contents, as in a list window.

### Input forms no longer flash their inherited buttons (6.1)

An input form that inherits `Fnd_IO_InputForm` showed its Save, Cancel and navigation
buttons, and the cog picture behind them, at the top left for a moment when it opened
and on each move to another record. The buttons are now placed before the form is first
drawn. A window opened larger than its form still moves them once, to its own bottom edge.
Nothing to change in a host.

### A form name set in `Fnd_Hook_IO_DisplayRecord` is honoured again (6.0.1)

6.0.0 checked that the input form existed before `Fnd_Hook_IO_DisplayRecord` ran, so a
table without an `Input` form whose hook calls `Fnd_IO_InputFormName` reported "has no
form named "Input"" and the record did not open. The check now runs after the hook.
Nothing to change in a host.
**For users:** records that showed that alert open again.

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
