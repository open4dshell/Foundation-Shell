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
The Select window opens sized to its contents: the width of its columns and the number of
records, from 440 pixels (and no more than nine-tenths of the screen) wide, and from twelve rows
(and no more than two-thirds of the screen) tall. A list with a picture column has rows 64 pixels
high. With no New button, Find sits at the left edge. The columns are
fitted to their contents before the list appears. The width is then remembered for each chooser
(table and columns) in a local preference: the user's own if they resize the window, or else
what the columns needed, which shrinks only if more than 15% was spare.
Column widths are remembered too, once the user drags a column; Cmd-Option-R fits the columns
again, remembers those widths instead, and returns the window to its automatic width.
`Fnd_Slct_WindowGeometry(rectangle)` makes every
window that size instead; with no parameter it returns the rectangle the last window had when it
closed, which no longer sizes the next one.
**For users:** in the list for choosing a related record (a contact for an invoice, say),
the search box at the top right is ready as the window opens, so typing narrows the list
straight away to rows with the text in any column. Once the list has been clicked, typing
jumps to the first match in the sorted column instead. Clicking a header sorts, and
Command-Option-R [Ctrl-Alt-R] fits the columns to their contents, as in a list window.

### One way to define columns: `Fnd_xxx_Table` then `Fnd_xxx_AddField` (6.1, #1)

The three list modules now take their columns the same way: say which table, then add its
fields. Nothing a host already calls changes; this is the form to use in new code.

```4d
Fnd_Out_Table(->[Invoice])             // in Fnd_Hook_IO_DisplayTable, before Fnd_Out_AddField
Fnd_Out_AddField(->[Invoice]Number; 80; "Invoice no.")
Fnd_Slct_Table(->[Invoice])            // just before Fnd_Slct_Record
Fnd_Slct_AddField("Customer.Name")
Fnd_Incl_Table(->[LineItem])           // at On Load, after Fnd_Incl_Attach
Fnd_Incl_AddField(->[LineItem]Quantity; 70)
```

`Fnd_Out_Table({table})` takes a table pointer, name or number and records the table the list's
columns are for. It adds and clears no column, because the hook runs once for each list window,
which is its own process, before any column exists. A table that is not the list's raises a bug
alert and changes nothing. With no parameter it returns the table Fnd_Out is building columns for.
`Fnd_Incl_Table({table {; list}})` chooses the included list the following `Fnd_Incl_AddField`
calls go to and checks that the table is the one the list shows. Leave the list's name out and it
takes the one list attached on the form; with none or several, a bug alert asks for the name. With
no parameter it returns the chosen list's table. `Fnd_Incl_AddField(field {; width {; header {;
alignment {; format {; enterable}}}}})` is `Fnd_Incl_AddColumn` without the list's name; a pointer
to a field of another table is reached through the one direct to-one relation from the children's
table, as in `Fnd_Slct_AddField`. `Fnd_Incl_AddColumn` and `Fnd_Incl_AddColumnIn` stay as they
were. `Fnd_Gen_TablePointer(table)` turns a pointer, a table name (any case) or a table number into
a table pointer, and raises a bug alert for a table that is not there. Guide chapters 5 and 6 show
all three.

Inside, the column code the three modules share now lives in the new `Fnd_Grid` module (column
definitions, defaults, formats, widths, the primary key, `Fnd_Grid_RelatedPath`). The three
`Fnd_Out` methods it replaced (`Fnd_Out_fieldType`, `Fnd_Out_fieldName`, `Fnd_Out_getPrimaryKey`)
remain as wrappers, so nothing changes for a host. The private `Fnd_Incl_SetButtons` is renamed
`Fnd_Incl_UpdateButtons`.

Fixed along the way: on a real (number) column, a format given to `Fnd_Incl_AddColumn`, or as
`fo_format` in a column object passed to `Fnd_Out_AddField`, was replaced by the default for the
type; it is now kept. (A format passed as `Fnd_Out_AddField`'s own parameter was already kept.) A
date, time or picture format may also be given as `Char(constant)`.
**For users:** a number column given a format by the host shows that format.

### Input forms no longer flash their inherited buttons (6.1)

An input form that inherits `Fnd_IO_InputForm` showed its Save, Cancel and navigation
buttons, and the cog picture behind them, at the top left for a moment when it opened
and on each move to another record. The buttons are now placed before the form is first
drawn. A window opened larger than its form still moves them once, to its own bottom edge.
Nothing to change in a host.

### An input form can be a form object (6.1)

`Fnd_IO_InputFormName` takes an optional second parameter, a form object, which is
shown in place of the named form. Set it in `Fnd_Hook_IO_DisplayRecord`, for
example by parsing the form's `form.4DForm` file and changing it in memory. Pass the name
of the form the object came from as the first parameter: Foundation still keys on
it. A form object always opens with `DIALOG`, whatever `Fnd_IO_UseDialog` says, so its
validation belongs in `Fnd_Hook_IO_OnValidate`. Nothing to do for hosts that do not use it.

**For users:** none.

### `Fnd_Dev_ConvertInputForm`: a modern copy of an input form (6.1)

`Fnd_Dev_ConvertInputForm(->[Contacts])` saves `Input_Modern` beside `Input`, with its
methods, and never changes the original. The copy is designed for Liquid Glass and Fluent UI,
so for 4D 21 R5 and later; earlier versions open it with ordinary fields further apart.
White backgrounds and black text become automatic, so it follows dark mode. Fields take
their look and height from two styles, `Fnd_ThemeField` and `Fnd_ThemeHeight`, which it adds
to the host's `styleSheets.css`: 24 high on the Mac, 19 for Fluent UI and 17 elsewhere. Rows
move down where the taller fields need room. The report gives the extra height, and names the
fields that are narrow and the project methods that name the original form: a test such as
`$formName_t="Input"` in `Fnd_Hook_IO_OnValidate` would skip the copy. The copy is a starting
point: adjust it in the Form editor, then name it with `Fnd_IO_InputFormName` in
`Fnd_Hook_IO_DisplayRecord`. Interpreted mode only.
**For users:** none until a host adopts a converted form.

### Virtual structure lists: tidier, and edits are no longer undone (6.1)

`Fnd_VS_CreateNameLists` offers English, French or another two-letter code, and makes lists
for the host's own tables only, not Foundation's. It no longer saves a copy of each list in
`[Fnd_List]`. That table keeps the lists your users edit, such as terms of sale, and puts
them back over your defaults when you install a new version. Copies of the title lists did
the same to your own later corrections. Lists edited in Foundation's List Editor are still
saved there.
**What to do:** if you have run the command before, delete the `[Fnd_List]` records whose
`List_Name` begins with `VS_`, unless you let users edit those lists. The lists themselves
are not affected.
**For users:** none.

### New databases open input forms with `DIALOG` (6.1)

When Foundation is first installed in a database, it creates `Fnd_Hook_Shell_Startup` with
`Fnd_IO_UseDialog(True)` in it, so every input form has a `Form` object and can hold
included lists. Delete the line to use `MODIFY RECORD`. A database that already has any
`Fnd_` method is not changed, even if its startup hook is missing and has to be created again.
**What to do:** nothing. To turn it on in an existing database, read chapter 12 of the Guide.
**For users:** none.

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
