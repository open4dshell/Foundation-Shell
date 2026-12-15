# 5. List windows

A list window shows a table's records in a listbox with a toolbar above it. In
Foundation 6 this is the `Fnd_Out` module: one shared form, columns built at
run time from an entity selection, and a **View Options** palette through
which the user chooses, orders, sizes and styles the columns and saves the
result as a layout. The developer decides which fields are offered, which are
hidden, and what the list looks like before anyone has touched it.

This replaces the classic output form of the 5.4 manual, a per-table `Output`
form with Header, Detail and Footer lines inheriting `Fnd_Tlbr_Toolbar`. That
form still works where a host has one and `Fnd_Out` is not switched on; nothing
here requires you to convert it. New hosts should not build one.

## What you need

1. **The `Fnd_Out` form**, a project form named exactly that, once per host and
   shared by every table. A component's forms cannot be the host's, so the
   installer (chapter 3) copies it into your `Project/Sources/Forms/`, along
   with `Fnd_Tlbr_Toolbar`. If it is not there, run `Fnd_Shell_Installer`. It
   holds one collection listbox named `Fnd_Out_ListBox` with no columns, bound
   to `Form.listData`, a subform for the search box, two invisible buttons for
   Cmd-W and Cmd-Option-W, and a three-line form method:

   ```4d
   Fnd_Gen_FormMethod
   Fnd_Tlbr_FormMethod
   Fnd_Out_FormMethod
   ```

   The listbox's object method is `Fnd_Out_ListBoxMethod`. The form inherits
   `Fnd_Tlbr_Toolbar`, which gives it the toolbar and status line.
2. **`Fnd_Out_Active(True)` in `Fnd_Hook_IO_DisplayTable`.** The switch is per
   process and per opening, so the hook sets it every time. Without it
   Foundation looks for the classic `Output` form. The hook the installer
   writes already has the line; a hook from an earlier version does not.
3. **An `Input` form** for the table (chapter 6), so that double-click opens a
   record.

Then `Fnd_IO_DisplayTable(->[Invoices])` opens the list: from the navigation
palette, the Open Table dialog, a related-records command or your own code.
Foundation supplies the rest: toolbar, status line, Find and Sort, the Window
menu, the View Options palette, saved widths and order, and the two hooks below.

## The standard columns

With nothing else said, Foundation picks a few of the table's own fields in
field order, skipping the primary key. Say what you want instead in the same
hook, per table:

```4d
Case of
	: (Fnd_Gen_CurrentTable=(->[Invoices]))
		Fnd_Out_Active(True)
		Fnd_Out_Table(->[Invoices])
		Fnd_Out_AddField("InvoiceNumber"; 0; "Inv. No")
		Fnd_Out_AddField("InvoiceDate"; 0; "Date")
		Fnd_Out_AddField("contact.reversedFullName()"; 0; "Contact")
		Fnd_Out_AddField("Total"; 0; ""; 0; <>Gen_MoneyFormat_t)
End case
```

`Fnd_Out_Table` is optional. It says which table the columns are for, so the code
reads the same as the Select dialog's and an included list's (below and in
chapter 6): a table, then its fields. It adds no column and removes none. The
table is a pointer, a table name or a table number. It must be the table the list
is open for: any other raises a bug alert and changes nothing. With no parameter it
returns the table now being built. The hook runs once for each list window, which
is a process of its own, before any column exists, so there is nothing for it to
clear.

`Fnd_Out_AddField` takes a field pointer, a path through the relations in ORDA
form (`contact.Company`, `invoice.contact.City`), a formula on the entity
(`contact.reversedFullName()`, an exposed function of your entity class), or an
object with `fo_field`, `fo_title`, `fo_type`, `fo_format`, `fo_hAlign`,
`fo_vAlign`, `fo_width`, `fo_minWidth`, `fo_maxWidth`, `fo_style` and
`fo_visible`. Width 0 means "estimate from the type": text 100, numbers 65
right-aligned, dates and times 65, booleans 19. This set is the layout called
**Standard**; "Reset to Standard" in the palette returns the user to it. An
interpreted host can replace it for a table with **Layout > Save** while Standard
is in force (see Layouts, below).

Columns are formula columns over `This`, the row's entity, so a path or a
function of the entity class is a column like any field. Headers sort nothing by
themselves: Sort is on the Select menu, as before.

## What the user may add

The palette offers the table's own fields and, block by block, the fields of
every related table up to five relations deep. Narrow that in the hook:

| Call | Effect |
|---|---|
| `Fnd_Out_HideField("Password")`, `Fnd_Out_HideField("@.Password")` | never offer this path; `@` wildcards |
| `Fnd_Out_OfferField("Subtotal")` | the first call for a table switches to "offer only what is listed" |
| `Fnd_Out_OfferFormula("This.fullName()"; "Contact"; Is text)` | offer a formula under Other Columns |
| `Fnd_Out_MaxRelationDepth(1)` | how far to walk the relations; 0 is the table's own fields only |
| `Fnd_Out_AllowCustomColumns(False)` | the user may not add formulas of their own to this list |

None of these touches a column you added with `Fnd_Out_AddField`. The same
rules can be written once, declaratively, in the host's
`Resources/Foundation/Fnd_Out/<Table>.json`: `offer.hide`, `offer.only`, `formulas`,
`appearance`, `allowCustomColumns`, and `builtInLayouts`. FPS has three such
files to copy from.

## Appearance for every list

`Fnd_Out_Default(tag; value)` sets a programmed default for every list in the
session; one argument reads it back. Tags are the constants `Fnd_Out_FontName`,
`Fnd_Out_TextSize`, `Fnd_Out_RowHeight`, `Fnd_Out_RowPixels`, `Fnd_Out_VAlign`,
`Fnd_Out_SpareWidth`, `Fnd_Out_Fill`, `Fnd_Out_AltFill`, `Fnd_Out_RelationDepth`, `Fnd_Out_MaxColumns`,
`Fnd_Out_AllowCustom` and `Fnd_Out_AllowPublish`. `Fnd_Out_SpareWidth` takes
`"none"` (the default: leftover width stays empty), `"last"` or `"text"` (the
widest text column). Set them in
`Fnd_Hook_Shell_Setup` or at the top of `Fnd_Hook_IO_DisplayTable`, as FPS sets
`Fnd_Out_Default("allowPublish"; True)`.

**Dark mode needs automatic colours.** The list follows the dark colour scheme
only if its list box's Alternate Background Color is **Automatic Alternate** in
the form editor (`"alternateFill": "automaticAlternate"` in the form's JSON).
Foundation's own forms are set that way; a host copy of the output form made
before 6.0.0 has a fixed light blue, which glares in the dark scheme. Leave
`Fnd_Out_Fill` and `Fnd_Out_AltFill` unset for the same reason: a fixed colour
stays fixed in both schemes. The toolbar strip above the list stays light for
now.

## What the user sees

**Select > View Options…** opens one floating palette that follows whichever
list window is in front.

- **Appearance**: a Layout menu, the list's font (Default is the application's
  list font), text size (with a custom size), row height in
  lines or pixels, vertical alignment, spare width (where the width left over in the window goes: nowhere, the last
  column or the widest text column), background and alternate colours.
  **Save** makes the font, size, height and colours the default for every list on
  this machine; **Reset** returns this list to the programmed default.
- **Columns**: a tick list in blocks, the table's own fields first, then one
  block per related table, then Custom Columns. Ticking inserts the column;
  dragging a header in the window reorders; dragging a border resizes, and the
  spare width goes where Appearance says. **Reset to Standard** discards every change.
- **Advanced** widens the palette for the highlighted column: title, font (the
  column's cells only; its header keeps the list's font), horizontal
  and vertical alignment, bold, italic, format, and **Use Default** to drop the
  overrides; below it, **Row Styles** (next section) and the formula box for
  custom columns, when the developer allows them.

**Select > Fit Column Widths** (Cmd-Option-R), also a button on the palette's
Columns page, sizes every visible column to its title and the rows of the
first three screens, at most two-fifths of the list's width; picture columns
keep theirs. A host can call `Fnd_Out_FitColumns({pages})` itself.

Everything the user does is saved when the window closes, in
`<active 4D folder>/<DatabaseName>/Fnd_Out/<Table>.json` on that machine (on a Mac,
`~/Library/Application Support/4D`),
and comes back next time. Hold Option and Shift while a list opens to ignore the
saved order and widths once.

## Layouts

A layout is a named set of visible columns, order, widths, font, text size, row
height and row-style rules. The Layout menu lists them and **Manage Layouts…**
renames, deletes and sets defaults.

| Kind | Who makes it | Where it lives | Shown as |
|---|---|---|---|
| Standard | the developer's `AddField` calls, or Layout > Save on Standard in an interpreted host | the latter in the table's `Fnd_Out/<Table>.json`, as `standard` | Standard |
| User | any user, Save As… | the user's `Fnd_Out/<Table>.json` | Name |
| Shared | a user with publish rights, Publish… | the data file, as a shared preference | Name (Shared) |
| Built-in | the developer, in an interpreted host | the host's `Resources/Foundation/Fnd_Out/<Table>.json` | Name (Built-in) |

**Save** in the Layout menu saves whatever kind of layout is in force: a user
layout is replaced; a shared one is republished when the user has publish
rights; a built-in layout, or Standard, is written to the table's developer file
from an interpreted host. A compiled host refuses the last two, and the user
uses Save As… instead.

Publish rights are the Designer, the Administrator and the Administration
group, or whatever `Fnd_Out_Default("allowPublish"; …)` says. A layout marked
default opens for every new user of that table, built-in first, then shared.

## Developer mode

An **interpreted** host is developer mode; nothing switches it on. The palette
then shows an **offer** tick per candidate column, which writes `offer.hide`
and `offer.only` into the table's `Resources/Foundation/Fnd_Out/<Table>.json` for you, and
the Layout menu gains **Save as Application Layout…** and **Delete Application
Layout**, which write `builtInLayouts` there. **Delete Application Layout** on
Standard removes a saved Standard and returns it to the one your `AddField`
calls describe. Compiled, those two refuse to run
and hidden candidates are not even listed. Ship the JSON files with your
application.

## Row styles

Two sources, the first that applies wins: a layout's **row-style rules**, made
in the Advanced panel from a condition written in the formula editor and a
style (bold, italic, underline, text and fill colour); and the hook
`Fnd_Hook_Out_RowStyle`, evaluated for every row with `This` as the entity:

```4d
#DECLARE()->$style_o : Object

$style_o:=New object

Case of
	: (Fnd_Gen_CurrentTable=(->[Invoices]))
		If (This.Total>500)
			$style_o.fontWeight:="bold"
		End if
	: (Fnd_Gen_CurrentTable=(->[Products]))
		If (This.ListPrice>500)
			$style_o.fontWeight:="bold"
			$style_o.stroke:="red"
		End if
End case
```

Return any of `fontWeight`, `fontStyle`, `textDecoration`, `stroke`, `fill`;
an empty object leaves the row alone. It is a 4D meta-info expression, so keep
it cheap: it runs for every visible row on every redraw.

## The context menu

A right-click (Control-click on the Mac) in a list calls
`Fnd_Hook_Out_ContextMenu(->table; $selected_es; $clicked_e; $row_i)` with the
table, the highlighted records as an entity selection, the entity under the
pointer (Null over empty space) and the clicked row number. The hook builds and
shows the menu itself. The generated template, which FPS uses as it stands,
offers New, Edit Record(s) up to a limit, Delete, Show Subset and Omit Subset,
calling `Fnd_Rec_NewRecord`, `Fnd_Out_EditRecord($row_i)`,
`Fnd_Out_EditSelection($selected_es)`, `Fnd_Rec_DeleteUserSet`,
`Fnd_Rec_ShowSubset` and `Fnd_Rec_OmitSubset`. Add your own items after them;
a commented example in the template archives the selection through ORDA.

## The search box

A list can show a search box in its toolbar band. It searches the whole table, not
the current selection, as the user types; Enter searches at once, and emptying the
box shows every record.

Add a subform object named exactly `Fnd_Out_Search`, with detail form
`Fnd_Out_Search`, to your `Fnd_Out` form once, drawn anywhere in the toolbar band at
about 192 × 26. Foundation places it when the list opens and on every resize, and
hides it when the window is too narrow.

Then declare what each table searches, in `Fnd_Hook_Out_SearchFields`, which
Foundation generates the first time `Fnd_Out` runs. FPS does this for three tables:

```4d
Case of
	: ($table_ptr=(->[Contacts]))
		Fnd_Out_AddSearchField(->[Contacts]LastName; "contains")
		Fnd_Out_AddSearchField(->[Contacts]FirstName; "contains")
		Fnd_Out_AddSearchField(->[Contacts]Company; "contains")

	: ($table_ptr=(->[Invoices]))
		Fnd_Out_AddSearchField(->[Invoices]InvoiceNumber; ""; "Inv. #")
		Fnd_Out_AddSearchField(->[Invoices]InvoiceDate)
		Fnd_Out_AddSearchField("contact.LastName"; ""; "Customer")

	: ($table_ptr=(->[Products]))
		Fnd_Out_AddSearchField(->[Products]ProductNumber)
		Fnd_Out_AddSearchField(->[Products]ProductName; "keyword")
		Fnd_Out_SearchHint("Number or name"; "Product numbers match from the start; names match whole words."+Char(Carriage return)+"Searches: "+Fnd_Out_SearchHelp)
End case
```

The empty box shows the fields it searches in grey, as many as fit, and hovering over
it lists them all.

Each field has a title, which is the name used in the hint and the tip. It is the
field's virtual field name by default, and `Fnd_VS_SetFieldTitle` changes it
everywhere. The optional third parameter changes it for the search box only. A
path with no virtual field name shows its last segment. The second parameter may be
`""`, which means `begins`.

The object form is for the tech-savvy. It takes the same three things as keys, using
the constants `fo_field`, `fo_operator` and `fo_title`, and a key outranks the matching
parameter:

```4d
Fnd_Out_AddSearchField(New object(fo_field; "contact.LastName"; fo_title; "Customer"))
```

To replace the hint or the tip altogether, call `Fnd_Out_SearchHint(hint; tooltip)`
after the declarations. The hint is shown as written. The tip may run to several
lines. An empty text keeps Foundation's own. `Fnd_Out_SearchHelp` returns the
generated list of field names, so the tip can include it, as the Products branch does.

A table with no declared fields has no box. A field is a pointer, or a text path for
one reached through relations. A text field takes an operator: `begins` (the default),
`contains`, `keyword` or `exact`. A number field is searched only when the text is a
number. A date field is searched only when the text is a date, which `Fnd_Out_SearchDate`
reads: a full date, today, yesterday, a bare day of this month, or a day and month in
the system's order.

For anything the declared fields cannot express, `Fnd_Hook_Out_Search` is called first
and may return an entity selection to display; returning Null falls back to the
declared fields. It is called with empty text too, when the box is cleared, so a
table with its own filter can keep it; Null then shows every record.

## The Select dialog

`Fnd_Slct_Record(->[Invoices])` shows a window listing a table's records and
returns the record number the user picks (`New record` if they click New, `No
current record` if they cancel). It is the list that stands in for a choice field:
the user sorts by header, types in the list to jump, searches in the box, and
double-clicks a row. Without more, it lists the first two fields after the primary key. Say what
you want with the same two calls as every other list, `Table` and `AddField`:

```4d
Fnd_Slct_Table(->[Invoices])
Fnd_Slct_AddField(->[Invoices]InvoiceNumber; 80; "Inv. No")
Fnd_Slct_AddField(->[Contacts]Company)
Fnd_Slct_AddField("contact.City"; 120)
$number_i:=Fnd_Slct_Record(->[Invoices])
```

`Fnd_Slct_Table` also starts a fresh definition: the dialog forgets its columns,
sort, search fields and text when it closes, so each call to `Fnd_Slct_Record`
needs its own. The options after the field are the same as `Fnd_Out_AddField`'s
(width, header, alignment, format). A pointer to a field of another table is reached
through the one direct to-one relation from this table to that one; with none, or
more than one, a bug alert says so and you pass a path as text instead.

`Fnd_Slct_Sort(2; -1)` sets the opening sort by column number, negative for
descending. `Fnd_Slct_AddSearchField`, `Fnd_Slct_SearchHint` and `Fnd_Slct_FormText`
set the search box and the two lines of text at the top. `Fnd_Slct_Table` with no
parameter returns the table now declared.

## Working with the list from your code

| Call | Does |
|---|---|
| `Fnd_Out_Update` | redraw the list after you changed records, and refresh the status line |
| `Fnd_Out_SynchroniseSelection` | make the classic current selection match what the list shows, before a classic command such as a print or export |
| `Fnd_Out_EditRecord($row_i)`, `Fnd_Out_EditSelection($selected_es)` | open a row, or every highlighted record in turn |
| `Fnd_Out_Info("highlighted")`, `("inSelection")`, `("state")` | counts and state for your own status text |
| `Fnd_IO_MultiWindow(False)` | show the record in the list's own window rather than a new one (FPS Products) |
| `Fnd_IO_AddMultipleRecords(True)` | after Save, offer another new record until Cancel (FPS Products) |

The selection the list shows is an entity selection in `Form.listData`; Find,
Sort, Show Subset and the rest replace it and the list follows. Foundation's
classic current selection is kept in step at the moments it matters, which is
what `Fnd_Out_SynchroniseSelection` is for when you need it yourself.

## Client-server: keeping the list fast

On a single-user machine or a fast local network you are unlikely to notice any
of this. It matters over a slower link, a WAN or a VPN, where every request to
the server costs a round trip. The list is built to ask the server for as
little as possible; a few choices in your hook decide how well that works.

- **Field columns cost only what is shown.** The list fetches records 80 at a
  time and asks only for the fields in its visible columns. A field column the
  user has hidden costs nothing, whether a plain field or one reached through a
  relation (`contact.City`), so offering many columns is safe.
- **A formula column is calculated for every row drawn, even when hidden.**
  Hiding a formula column does not stop 4D evaluating it. Leave a formula
  column out of the standard columns unless it is meant to be seen, and let the
  user add it from View Options.
- **A function in a column should not run on the server.** A column such as
  `contact.reversedFullName()` calls an entity class function for every row
  drawn. An ordinary data model function runs on the server, so each row costs
  two round trips: one to load the related record and one to call the
  function. In FPS that came to 822 requests for the Contact column against 12
  for the invoices themselves, over five pages. Declare the function `local`,
  so it runs on the client:

  ```4d
  local Function reversedFullName()->$result_t : Text
  	$result_t:=This.LastName+", "+This.FirstName
  ```

  or make it a computed attribute (`Function get reversedFullName`), which the
  server works out and returns with the other fields. Computed attributes are
  not offered as candidates yet; add one with `Fnd_Out_AddField`.
- **Row-style rules are cheap.** A rule adds the fields its condition reads to
  each 80-row request and nothing more. `Fnd_Hook_Out_RowStyle` runs for every
  visible row on every redraw, so the advice on functions applies to anything
  it calls.
- **Searches need no special care.** A search result is read 80 rows at a time
  with the list's columns, like the full list.

There is nothing to set up. Each list names its own optimisation context, one
per table, so the server remembers which fields that table's list reads from
one opening to the next. To see the traffic for yourself, call
`ds.startRequestLog` on a remote client, use the list, then read
`ds.getRequestLog()`.

## Known limits in the beta

- Clicking a column header does not sort; use Sort.
- View Options has no keyboard shortcut yet.
- Computed attributes of an entity class are not offered as candidates; add
  them with `Fnd_Out_AddField` or `Fnd_Out_OfferFormula`.
- Layouts are per machine user, not per Foundation user.
