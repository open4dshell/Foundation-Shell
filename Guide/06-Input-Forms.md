# Building a Foundation input form

How a host database gives one of its tables a data-entry form that Foundation
drives: navigation between records, the Save and Cancel paths, record I/O and
window handling all come from `Fnd_IO_InputForm`; you draw the fields and wire
the related tables. The worked example is the demo database, Foundation Product
Sales: an `Invoices` record (table 6) with its `Contacts` parent (table 4) and
its `LineItems` children (table 7).

Written for a developer or an AI agent building such forms from a catalog.
Everything an agent cannot see at compile time is marked **not checked by the
compiler**.

## 1. Where the form lives, and why

Input forms are **table forms**: `Project/Sources/TableForms/<n>/Input/`, where
`<n>` is the table *number* from `catalog.4DCatalog` (`<table name="Invoices"
… id="6">`), not its name. Foundation opens records with `DIALOG`,
`MODIFY RECORD` or `MODIFY SELECTION` on the table, and each of those takes a
form of that table, named `Input` unless `Fnd_IO_InputFormName` sets another.
`Fnd_IO_InputForm`, which supplies the buttons and record handling, is a
project form under `Forms/`; your table form inherits from it. This is
deliberate, not legacy drift.

| File | Holds | Bound by |
|---|---|---|
| `TableForms/6/Input/form.4DForm` | the form, JSON | — |
| `TableForms/6/Input/method.4dm` | the form method, a thin shell | `"method": "method.4dm"` at the top level of `form.4DForm` |
| `TableForms/6/Input/ObjectMethods/<objectName>.4dm` | one per object that has code | `"method": "ObjectMethods/<objectName>.4dm"` on that object |

**A method file is bound only by its `method` property.** Without it the file
is compiled and never run: a form with no form-level `method` opens with no
buttons, no title and empty lists, and the compile check is clean. An object
also receives only the events listed in its own `events` array (sections 4
and 5 give them).

> **Where this chapter overrides general 4D guidance.** Agent instruction
> files and templates written for 4D in general often say otherwise. For
> Foundation input forms, this chapter wins on these points:
>
> - input forms are **new table forms**, not project forms under `Forms/`;
> - the form's own record is read **classically**, related data with ORDA
>   (section 2);
> - child records are shown in **included lists** (section 5), which Foundation
>   builds and fills: no listbox, column or query of your own, and no process
>   or interprocess variables;
> - the form subscribes to **all eight events**, handled or not (section 3);
> - objects are named **`Table-Field`**, not `prefix_name` (section 3).

## 2. Classic for the form's own record, ORDA for everything else

The current record is what exists while the form is open, so the form reads
its own record classically (`[Invoices]InvoiceNumber`) and reaches related
data with ORDA (`ds.LineItems.query(…)`). That is the rule here, narrower than
"never mix": **classic for this record, ORDA for the rest.** The record's
parents count as part of this record: a parent display field is a classic
field token loaded by `RELATE ONE` (section 4). Child records are ORDA, but
you write none of it: an included list (section 5) runs its own query.

**A form with child lists takes the DIALOG route.** Included lists need it. A
database new to Foundation has it on already; in an older one, turn it on in
`Fnd_Hook_Shell_Startup`, for the database or for the tables whose forms have
lists:

```4d
Fnd_IO_UseDialog(True)  // or Fnd_IO_UseDialog(->[Invoices]; True)
```

Read chapter 12 before you do: under `DIALOG`, `On Validate` never fires, so
code that must run as the record is saved goes in `Fnd_Hook_IO_OnValidate`.
A form with no child lists may stay on the default `MODIFY RECORD` route.

Under `DIALOG` the form has a `Form` object, one for the whole visit, so it
survives moving between records. Anything the form and its objects share goes
there (`Form.invoiceKeep`, `Form.employeeTabs`), and application-wide state in
`Storage.<Project>`. The form needs no process or interprocess variables.
Each included list keeps its own state on `Form` too, under the list's name.

Two pieces of housekeeping go with the methods you add. First, typing.
Whether the compiler insists depends on the project's **Compilation path**
setting: where it requires all variables to be typed, it reports "has not been
explicitly declared in the typing methods" for each parameter it cannot find
in a method whose name starts with `Compiler`; on the default setting it
infers them and says nothing. The entries do no harm either way, so add one
for each helper you copy that has parameters or a result, and for each
included-list callback you write (section 5), and no others.
`Gen_IO_DisplayParent` is needed only where a parent field is clickable
(section 4):

```4d
// Compiler_ACME
If (False)  // Read by the compiler, never run
	C_POINTER(Gen_GetFieldPtr_Name; $0; $1)
	C_POINTER(Gen_IO_DisplayParent; $1; $2)  // only if you copied it
	C_TEXT(Gen_WindowTitle; $0)
	C_TEXT(Gen_FormCheck; $1; $2; $3)
	C_OBJECT(Invoice_LineChanged; $1)  // an included-list callback, if you wrote one
	C_BOOLEAN(Invoice_LineChanged; $0)
End if
```

Second, register every method you add, helpers included, in
`Project/Sources/folders.json`; the IDE's method folders come from that file:

```json
"ACME": {
	"methods": ["Compiler_ACME", "Gen_FormCheck", "Gen_GetFieldPtr_Name", "Gen_WindowTitle"]
}
```

(add `Gen_IO_DisplayParent` and any callbacks when you write them).

## 3. Making one

The installer (chapter 3) puts `Forms/Fnd_IO_InputTemplate` in your project,
beside `Fnd_IO_InputForm` which every input form inherits. It is a copy-from
template whose help object lists these same steps; copy its objects into the
new form, then delete the help object. Several things in it are historical:
- the "window size 450 x 300" step: use automatic sizing with the margins below;
- its margins (19 and 20) and its 16-pixel fields;
- its placeholder bindings to `[Products:5]Description:4`, which belong to no
  table of yours: rebind every object you keep from your own catalog;
- the step "Associate and Activate the Fnd_Shell, then select `<None>`", a
  setting from older 4D: skip it; Foundation builds its menus at run time and
  the inherited form needs nothing else;
- the `LargeField` and `LargeLabel` classes, which no shipped style sheet
  defines: leave them out;
- page 0 written as `null`, which is right only for a tabless form.

1. **Read the catalog first.** Take the table's fields in order with their ids
   and types, its N-to-1 relations (they become parent fields) and its 1-to-N
   relations (they become included lists). Every `dataSource` token is
   `[Table:tableId]Field:fieldId`; a wrong id binds silently to the wrong
   thing, so derive them, never guess. The ORDA names of a relation are on
   its `<relation>` element: `name_Nto1` is the name used from the child
   (`name_Nto1="invoice"` gives `This.invoice.…` from a line item), and
   `name_1toN` the name used from the parent, which is the one an included
   list is attached by (`name_1toN="lineItem"` gives
   `Fnd_Incl_Attach(…; "lineItem"; …)` on the Invoices form). A parent's display field is the field a user knows the record
   by: its `Name` field if it has one, otherwise the first text field that
   identifies it (`Company`, `company_name`), or its picture field when it
   holds nothing else.
2. **Write `form.4DForm`.** Four settings are load-bearing:
   `"method": "method.4dm"`; `"inheritedForm": "Fnd_IO_InputForm"`; all
   **eight** events (`onLoad`, `onValidate`, `onActivate`, `onCloseBox`,
   `onOutsideCall`, `onClick`, `onDataChange`, `onResize`), plus `onUnload`
   where the visit runs in a transaction (section 5); and
   `formSizeAnchor` naming the object whose bottom-right corner is furthest
   down and right (usually the tab control, or the last field on a tabless
   form), with `"rightMargin": 20` and `"bottomMargin": 60`. The form's width
   is then the anchor's right edge plus 20 and its height the anchor's bottom
   edge plus 60. The 60 makes room for the inherited Save, Cancel and
   navigation buttons: in the editor they sit at the top left under a "hide
   this" picture, and `Fnd_IO_InputFormMethod` moves them to the bottom when
   the form loads. **`pages[0]` is the background layer drawn on
   every page, not a page**: a form whose only entry is `pages[0]` crashes 4D
   on open with no message, and a compile check cannot see it. Every form
   needs `pages[1]`. On a **tabless** form, put everything on `pages[1]` and
   leave `pages[0]` empty. On a **tabbed** form, the record's fields, parent
   fields and the tab control go on `pages[0]`, and each included list gets a
   page of its own from `pages[1]` (section 5).
3. **Lay out the record's own fields**, one label and one field per row. Name
   objects `Table-Field` with a hyphen (`Invoices-InvoiceNumber`,
   `Label-InvoiceNumber`); the template's `Fnd_IO_Field1…n` names are a
   starting point, nothing depends on them. Hyphens are fine; full stops are
   not (object notation reads them as property access). Labels use 4D's
   reference syntax (`<?3>:` is field 3 of the current table, `<?[4]>:` is
   table 4's name) so they follow renames. A single-line input at the form
   font is **17 pixels** high, not the 21 the editor draws. `ID` is shown,
   non-enterable: these are developer forms. An enterable field is `sunken`,
   with stroke and fill both `automatic` so that it follows dark mode (never
   one without the other), and needs no `events` of its own:
   Foundation does not use `On Data Change`, so add `"events":
   ["onDataChange"]` only to a field whose change the form method handles.
   The template's fields carry it; it does no harm, but nothing reads it.
4. **Set what grows, and the smallest window.** Without these settings the
   fields stay put while the window changes size around them:
   - every input that ends its row gets `"sizingX": "grow"`. Where two fields
     share a row, only the right-hand one grows; the left one, and all labels,
     have no sizing setting;
   - one object takes the extra height, `"sizingY": "grow"`: the tab control
     with its included lists or, on a tabless form, the last multi-line field.
     Anything below that object gets `"sizingY": "move"`. A form with only
     single-line fields has nothing that grows taller;
   - draw the form at its **smallest useful size** and let the window grow
     from there. Foundation reopens a window at the size it was left, but never
     smaller than the form, so a form drawn tall always reopens tall. A
     multi-line field that often holds one line is drawn one line high (17),
     and wraps by itself once it grows; a tab control is drawn tall enough for
     a few rows of its lists;
   - `windowMinWidth` and `windowMinHeight` are then the form's own size: the
     anchor's right edge plus 20, and its bottom edge plus 60. Change both
     whenever the layout changes.
5. **A parent field per foreign key** (section 4), clickable only if the parent
   table has an input form of its own.
6. **A tab control and an included list per child relation** (section 5):
   a subform container each, attached at `On Load`. The lists need no object
   methods, and decide for themselves whether their rows open.
7. **The form method** (below), and an object method only on a parent field
   that opens the parent's input form (section 4). Where the parent table has
   no input form the field is inert, with no method and no events; a form
   with no clickable parent field and no tab method has no `ObjectMethods/`
   folder at all.
8. **Check the JSON, compile, then open it** (section 7). The compiler
   validates code, never form JSON: a form with no `method` property, or a tab
   that changes nothing, compiles clean. Read the saved JSON back, or run
   `Gen_FormCheck` from `Toolkit/`, before reporting, and say which checks
   were left for someone to click through.

A complete, minimal tabbed form, shown for FPS's Invoices with one parent and
one child (layout values are only an example; ids come from the catalog):

```json
{
	"$4d": {"version": "1", "kind": "form"},
	"destination": "detailScreen",
	"inheritedForm": "Fnd_IO_InputForm",
	"method": "method.4dm",
	"events": ["onLoad", "onValidate", "onActivate", "onCloseBox", "onOutsideCall", "onClick", "onDataChange", "onResize"],
	"formSizeAnchor": "Invoices-Tabs",
	"rightMargin": 20,
	"bottomMargin": 60,
	"windowSizingX": "variable",
	"windowSizingY": "variable",
	"windowMinWidth": 600,
	"windowMinHeight": 394,
	"pages": [
		{
			"objects": {
				"Label-InvoiceNumber": {"type": "text", "text": "<?3>:", "left": 20, "top": 20, "width": 100, "height": 17, "textAlign": "right"},
				"Invoices-InvoiceNumber": {"type": "input", "dataSource": "[Invoices:6]InvoiceNumber:3", "left": 128, "top": 20, "width": 120, "height": 17, "sizingX": "grow"},
				"Label-Contacts": {"type": "text", "text": "<?[4]>:", "left": 20, "top": 48, "width": 100, "height": 17, "textAlign": "right"},
				"Contacts-Company": {"type": "input", "dataSource": "[Contacts:4]Company:4", "left": 128, "top": 48, "width": 280, "height": 17, "sizingX": "grow",
					"enterable": false, "focusable": false, "borderStyle": "raised", "stroke": "automatic",
					"events": ["onClick"], "method": "ObjectMethods/Contacts-Company.4dm"},
				"Invoices-Tabs": {"type": "tab", "left": 20, "top": 84, "width": 560, "height": 250,
					"sizingX": "grow", "sizingY": "grow", "action": "gotoPage", "labels": ["Line items"]}
			}
		},
		{
			"objects": {
				"Invoices-LineItems": {"type": "subform", "detailForm": "Fnd_Incl_List", "dataSourceTypeHint": "object",
					"left": 28, "top": 112, "width": 544, "height": 214, "sizingX": "grow", "sizingY": "grow",
					"borderStyle": "none"}
			}
		}
	]
}
```

The included list is all the form carries for the line items: a subform
container showing Foundation's `Fnd_Incl_List`, with expression type Object
and no expression. Its columns come from the form method. It is the same
whether or not LineItems has an input form: the list opens rows only where
there is one.

The parent field's click-through does need its target's input form (section
4). Contacts has one in FPS. Where the parent has none, the field drops
`events` and `method` and takes the inert style of section 4:

```json
"Contacts-Company": {"type": "input", "dataSource": "[Contacts:4]Company:4", "left": 128, "top": 48, "width": 280, "height": 17, "sizingX": "grow",
	"enterable": false, "focusable": false, "borderStyle": "sunken", "stroke": "#696969", "fill": "transparent"}
```

A picture field, such as a parent that is only a photo, is an `input` with
`"dataSourceTypeHint": "picture"` and `"pictureFormat": "proportionalCenter"`,
not a `picture` object, which has no data source.

### The form method

```4d
var $formEvent_o : Object

$formEvent_o:=FORM Event

Case of
	: ($formEvent_o.code=On Load)
		SET WINDOW TITLE(Gen_WindowTitle)
		Fnd_Menu_Window_Add  // Update the Window menu
		RELATE ONE([Invoices]Contact_ID)  // One per foreign key: loads the parent display field
		Fnd_Incl_Attach("Invoices-LineItems"; "lineItem"; New collection("product.ProductName"; "Quantity"; "SellPrice"); New object("orderBy"; "product.ProductName asc"))
End case

Fnd_IO_InputFormMethod
```

Declare, then assign: initialising on the `var` line is a syntax error before
4D 21. `Fnd_IO_InputFormMethod` must be **called**; where it sits does not
matter, the title included: it sets a title only when the window has none, or
has one it set itself, so the form method's `SET WINDOW TITLE` stands either
way. A `Case of` on the event code is right here because the form subscribes
to eight events.

**`On Load` runs for every record.** Foundation's navigation buttons display
each record afresh, so `On Load` runs again on every move, and the parents and
child lists attached there follow the record. Attach every included list at
`On Load`; attaching it again for the next record only reloads it, keeping
the user's column widths, order and sort. Per-table
setup that must happen **before the window opens** (window type, title, nav
buttons) goes in the `Case of` on the table pointer in
`Fnd_Hook_IO_DisplayRecord`, as FPS does for `[CompanyInfo]` and `[Invoices]`.

**A new record gets its key at `On Load`, in one place for every table.**
Foundation's sequence numbers (`Fnd_SqNo`) number each table's key:
`Fnd_SqNo_SetRecordID` fills it when it is still 0, from a counter kept per
table in `[Fnd_SqNo]`. Call it once, inside the `Your code` markers of
`Fnd_Hook_IO_InputFormMethod`, which runs for every input form, a new child
opened from an included list included:

```4d
If (Form event code=On Load)
	Fnd_SqNo_SetRecordID  // The form's table; a key already set is left alone
End if
```

The key is the table's first field unless `Fnd_Hook_SqNo_SetIDField` names
another; it must be a longint with no `autosequence` of its own, so 4D and
Foundation do not both number it. A table that already holds records starts
its counter above the highest key once, with `Fnd_SqNo_Fix(->[Invoices])`.

**Window titles come from `Gen_WindowTitle`** (in `Toolkit/`), never from a
hand-built string: it reads the current table and record, says "Invoices: New
Record" for a new one, and clips long titles. Copy it and
`Gen_GetFieldPtr_Name` into your project. The title uses the table's `Name`
field, or its first text field when it has none; where that is not enough
(a first name alone, say), add a branch to the `Case of` in `Gen_WindowTitle`
following the commented `[Invoices]` example:

```4d
: ($table_ptr=(->[Contacts]))
	$windowTitle_t:=$windowTitle_t+": "+[Contacts]FirstName+" "+[Contacts]LastName
```

The form method's `SET WINDOW TITLE` sets the title once the form has loaded,
and again for each record. If it must be right before the window first
appears, also call `Fnd_Wnd_Title(Gen_WindowTitle)` for that table in
`Fnd_Hook_IO_DisplayRecord`, with the other before-the-window setup.

## 4. Navigating up: the parent as a display field

Do not show the raw foreign key. Bind the field to the **parent's** display
field, `[Contacts:4]Company:4` rather than `[Invoices:6]Contact_ID:2`, with
`enterable: false` and `focusable: false`. The form method's `RELATE ONE`
loads it. The object takes `"events": ["onClick"]` and
`"method": "ObjectMethods/<objectName>.4dm"`, and the object method is one
line:

```4d
Gen_IO_DisplayParent(->[Contacts]; ->[Invoices]Contact_ID)
```

A parent with no text worth showing, such as a table holding only a picture,
is handled the same way: bind the parent's picture field itself, in an `input`
object (section 3 gives its two picture properties), with the same
`RELATE ONE`, events and one-line method.

**A click-through needs somewhere to land.** The wrapper opens the parent
table's own input form. If that table has none (no `TableForms/<n>/Input/`),
the click opens nothing: Foundation shows a bug alert naming the table and
the form it looked for (a 4D error before Foundation 6.0). Build the parent's input form first, or leave the
click-through out: no method, no events, and the inert style below, so the
field shows the parent's name and nothing more. An included list makes the
same decision for its own rows (section 5).

**Call the wrapper, never `Fnd_IO_DisplayRecord` directly.**
`Fnd_IO_DisplayRecord` unloads the related record on return, so a direct call
leaves the field **blank the moment the user clicks it**: the parent window
opens correctly and the field empties behind it. The wrapper (in `Toolkit/`) is `RELATE ONE`, display, `RELATE ONE` again, and exists because the two
statements are only correct together.

**One click or two buttons.** A field carrying the method is enough where the
parent is set elsewhere and only ever looked at. Where the user must also
*change* or *create* the parent, the field carries no method and **Display**
and **Choose** buttons sit beside it: one handler cannot serve three
intentions. FPS's `Invoices` form shows the full set as View, Clear, Select and
New Contact buttons, with `SelectContact` as the chooser form. The chooser is
the host's own: the Toolkit supplies no generic one. Where nothing yet needs
changing the parent, build the one-click field and leave choosing out.

**Read-only fields must not look alike.** Inert (`ID`, a total): `sunken`,
stroke `#696969`, fill transparent. Clickable (a parent field with no buttons):
`raised`, stroke `automatic`. Raised is a button affordance, so **raised only
where the object has a method.**

## 5. Navigating down: child lists

A list of the record's children (an Invoice's line items, an Employee's
assignments) is an **included list**: a list Foundation shows on the input form,
fills, and keeps filled as the navigation moves from record to record.

**Included lists need the DIALOG route.** If `Fnd_Hook_Shell_Startup` does not
already turn it on, do so there, for the table or for the whole database:

```4d
Fnd_IO_UseDialog(True)
```

### Placing it

An included list is a **subform container** on the input form. In the form
editor:

1. Draw a subform container where the list goes.
2. Name it. The object name is the **list name**, which every Fnd_Incl call takes
   first, so make it say what it lists: `Invoices-LineItems`.
3. Pick **Fnd_Incl_List** as its detail form. Foundation publishes it.
4. Set its expression type to **Object**, and leave its expression empty:
   Fnd_Incl gives it one.

That is all the form carries. The listbox, its columns, its buttons and its filter
are inside the subform. In the form editor the container shows Foundation's cover
for it, not its contents. Set the container's resizing as you want the list to
grow with the window; the list fills the container.

### Attaching it

At `On Load`, name the relation from the form's table to the children and the
columns to show:

```4d
If (Form event code=On Load)
	Fnd_Incl_Attach("Invoices-LineItems"; "lineItem"; New collection("product.ProductName"; "Quantity"; "SellPrice"); New object("orderBy"; "product.ProductName asc"))
End if

Fnd_IO_InputFormMethod
```

The relation path is the one-to-many name from the structure (`name_1toN`),
and may cross more than one relation: `"invoice.lineItem"`. A column is a field
pointer, an attribute path from the child, which may cross a relation
(`"product.ProductName"`), or an object with `Fnd_Out_AddField`'s `fo_*`
properties. Columns can also be added one by one after `Fnd_Incl_Attach`. The
form shared with the list windows (chapter 5) and the Select dialog names the
table once, then adds fields:

```4d
Fnd_Incl_Table(->[LineItems])
Fnd_Incl_AddField(->[LineItems]Quantity; 70)
Fnd_Incl_AddField(->[Product]ProductName; 220; "Product")
Fnd_Incl_AddField("product.Category.Name"; 120)
```

`Fnd_Incl_Table` chooses the list the following `Fnd_Incl_AddField` calls go to, and
checks that the table is the one the list shows, the children of its relation. Leave
the list's name out and it takes the one list attached on the form; with none, or
more than one, a bug alert says so and asks for the name as the second parameter:
`Fnd_Incl_Table(->[LineItems]; "Invoices-LineItems")`. A list that is not attached
yet, or a table that is not the list's, raises a bug alert and chooses no list.
The choice lasts for the process, so call it again after each `Fnd_Incl_Attach`
(at `On Load`, as the attach is). With no parameter it returns the table of the list
now chosen. `Fnd_Incl_AddField` takes what `Fnd_Incl_AddColumn` does after the list's
name: the width, header, alignment, format and enterable options. A pointer to a
field of another table (`->[Product]ProductName`) is reached through the one direct
to-one relation from the children's table to that one, as in the Select dialog; with
none, or more than one, pass a path as text.

`Fnd_Incl_AddColumn` still works and takes the list's name in every call:

```4d
Fnd_Incl_AddColumn("Invoices-LineItems"; ->[LineItems]Quantity; 70)
Fnd_Incl_AddColumn("Invoices-LineItems"; "product.ProductName"; 220; "Product")
```

`On Load` runs for every record the navigation shows. Attaching again only
reloads the list: the user's column widths, column order and sort carry to the
next record. They are also saved on the user's machine, per form, list and
relation, and come back in the next session. The last column always reaches the
list's right edge.

Click a header to sort; click it again to reverse.

The options, all optional:

| Option | Type | Meaning |
|---|---|---|
| `orderBy` | Text | ORDA order string for the first sort; header clicks take over |
| `open` | Text | How rows open (below) |
| `buttons` | Text | The buttons to show under the list, any of `"add edit delete"` |
| `onCellChange` | Text | Host method called before a changed cell is saved |
| `onAddRow` | Text | Host method called with a row added in place before its first save |
| `onDeleteRow` | Text | Host method called with a row before it is deleted |
| `onSaveError` | Text | Host method called when a save, an add or a delete fails |

Each callback is a host method shared with components, declared
`#DECLARE($info_o : Object)->$go_b : Boolean`.

### Tabs

More than one child goes behind a tab control on page 0, in one of two ways:

- **One container per page**: the tab has `"action": "gotoPage"`, each list is on
  its own page, and each is attached at `On Load`. A list on a page not shown yet
  is filled when its page is first shown.
- **One container, re-targeted**: the tab has a method of its own that attaches
  the same list to another relation path, with that relation's columns.
  Re-targeting rebuilds the columns.

Under the DIALOG route a `gotoPage` tab starts on page 1 again for each record.
To keep the page across Next and Previous, turn on `Fnd_IO_KeepPage`, for the
database, a table or one form, as `Fnd_IO_UseDialog` is.

### Keeping current

Foundation reloads every included list when the input window comes to the
front, keeping the highlighted rows and the sort. After changing children from
code, call `Fnd_Incl_Update` (one list, or every list on the form).

### A list of the form's own table

A relation path that leads back to the form's table (a self-join) gives a
read-only list whose rows never open: one of them may be the record being
edited.

### Opening a row

A double-click, or the Edit button (`"buttons"; "edit"`), opens the row in the
child table's input form; `Fnd_Incl_EditRow` does the same from code. Next and
Previous there page through the list's rows. The `open` option says how:

- `"process"`: in a window and process of its own;
- `"modal"`: in a modal window in front, in this process, so what it saves joins
  this record's transaction;
- `"none"`: rows do not open.

Unset, rows open modally while the process is in a transaction, and in their own
process otherwise. A child table with no input form, or a list of the form's own
table, never opens rows. Edit is greyed while nothing is highlighted, or when rows
cannot open.

### Filtering

Alt-click (Option-click) a column's header: a small panel appears over the header,
with an operator and a value, and the list narrows as you type.

- Text: contains, starts with, is, is not.
- Numbers: `=`, `≠`, `<`, `>`, `≤`, `≥`.
- Dates: is, is before, is after, is not.
- Booleans: is True, is False.

A time, picture or formula column has no filter. The ✕, or another Alt-click on
the same header, clears the filter; an Alt-click on another header moves it. The
filter holds while the list reloads, and is cleared on another record or another
page.

### Typing into the list

A column is typed into when it is declared enterable: the seventh parameter of
`Fnd_Incl_AddColumn`, or `fo_enterable` in an `fo_*` object. Only the children's
own attributes can be: a column across a relation, or a formula, is read-only.
Click a highlighted row's cell to type; a double-click still opens the row.

A changed cell is saved as soon as it is left. To check or derive values first,
name a host method as `onCellChange`:

```4d
Fnd_Incl_Attach("Invoices-LineItems"; "lineItem"; $columns_c; New object("onCellChange"; "Invoice_LineChanged"))
```

```4d
// Invoice_LineChanged: shared with components
#DECLARE($info_o : Object)->$go_b : Boolean
// $info_o holds entity, attribute (the column's attribute path), oldValue and list
$go_b:=($info_o.entity.Quantity>=0)  // False puts the old value back, and nothing is saved
If ($go_b)
	$info_o.entity.Extended:=$info_o.entity.Quantity*$info_o.entity.SellPrice  // Saved with the cell
End if
```

### Adding and deleting rows

The Add and Delete buttons (`"buttons"; "add edit delete"`) add and delete rows;
Fnd_Incl greys them when they cannot act. `Fnd_Incl_AddRow` and
`Fnd_Incl_DeleteRow` do the same from code.

- **Add** on a list with an enterable column creates the row in place, linked to
  this record, at the end of the list, and puts the cursor in its first enterable
  cell; Alt-click (Option-click) opens a new child in its input form instead. On a
  list with no enterable column, Add always opens the input form, in front. Add is
  greyed until the record has been saved once.
- **Delete** asks once, then deletes the highlighted rows.

`onAddRow` gets each row added in place before its first save, to fill in what the
table needs (its key, if the table does not assign one); a child added in its input
form is numbered there, so a list with no enterable column needs none.
`onDeleteRow` gets each row before it is deleted. Either can return False to stop.
`onSaveError` gets `{entity; status; list}` when a save, an add or a delete fails;
without one, an alert gives the reason. Either way the row is read again from disk.

### The transaction an enterable list needs

Rows typed into, added or deleted are saved at once, each on its own. For Cancel
to undo them along with the record, put the visit in a transaction. Fnd_Incl never
starts, validates or cancels one: the form's hooks do.

```4d
// Fnd_Hook_IO_InputFormMethod
If (Current form table=(->[Invoices]))
	Case of
		: (Form event code=On Load)
			START TRANSACTION
			Form.invoiceKeep:=False
		: (Form event code=On Unload)
			If (Form.invoiceKeep)
				VALIDATE TRANSACTION
			Else
				CANCEL TRANSACTION
			End if
	End case
End if
```

```4d
// Fnd_Hook_IO_InputFormButton
If (Fnd_Gen_CurrentTable=(->[Invoices]))
	Form.invoiceKeep:=($button_t#"cancel@")  // Kept on Save, and on Next, Previous, First and Last
End if
```

Turn on the form's `onUnload` event. Transactions nest: a row opened modally from
this list (`open` "modal", or unset while in a transaction) joins this one, and its
own form's hooks can nest another inside it.

### Reaching into the list

`Fnd_Incl_List("Invoices-LineItems")` returns the list's state, from the input
form or from inside the list: its rows (`records`), the highlighted rows
(`highlighted`), the current row (`currentItem`), the relation path and the
options. Read it; change the list through the calls above.

## 6. Validation before saving

Pre-save checks go in **`Fnd_Hook_IO_InputFormButton`**. The Save button
belongs to the inherited form, so there is no object method of yours to hold
them. The hook receives the button name in lower case (`"save"`, `"cancel"`,
`"first"`, …) and returns `$allow_b`, already set to True above the
`Your code` marker; set it to **False** to stop the default action. Branch on
`Fnd_Gen_CurrentTable`; on failure alert, put the cursor in the offending
field by the object name the `Table-Field` convention makes predictable, and
set `$allow_b:=False`. By name, `GOTO OBJECT` needs the star:

```4d
If (($button_t="save") && (Fnd_Gen_CurrentTable=(->[Contacts])) && ([Contacts]LastName=""))
	Fnd_Dlg_Alert("A contact needs a last name.")
	GOTO OBJECT(*; "Contacts-LastName")
	$allow_b:=False
End if
```

A table with no rules needs nothing here: `$allow_b` stays True.

Watch the empty test on a text field: `If ([Contacts]EmailAddress=!00-00-00!)`
compiles cleanly and throws "A function was expected" at runtime. The test is
`=""`. This hook sees the UI only; a rule that must hold however a record is
written belongs where every path passes.

Code that must run as the record is saved, as opposed to a check that may
stop the save, goes in `Fnd_Hook_IO_OnValidate` (chapter 12). The form method
needs no `On Validate` branch for it.

## 7. Checking a form, and building more than two

Check **every** form for the invariants a compile check cannot see, one form
or fifty:

- `pages` has at least two entries (section 3, step 2);
- `"method": "method.4dm"` at the top level, and on every object with code a
  `method` path naming its file in `ObjectMethods/` exactly, with that
  object's `events` listed;
- each tab control has `"action": "gotoPage"` (and as many labels as pages
  after page 0) or a method of its own;
- table and field ids match the catalog; eight events; `inheritedForm` set;
  no duplicate object names; no orphan or missing object-method files;
- each included list is a subform container showing `Fnd_Incl_List`, with
  expression type Object and no expression; its name appears in your code,
  so something attaches it; and where the attach call names its relation
  path as a literal, the path starts with a relation of the form's table;
- every table a parent field opens has an input form of its own. "Opens"
  means an object method calls `Gen_IO_DisplayParent(->[…]` or
  `Fnd_IO_DisplayRecord(->[…]`; an inert field opens nothing and passes. An
  included list needs no such check: it opens rows only where the child
  table has an input form.

`Toolkit/Gen_FormCheck` makes most of these checks for you. Run it through
Foundation's compile-check watcher:
`{"action": "test", "method": "Gen_FormCheck", "parameters": ["Invoices", "Input"]}`.
It validates the form against the running 4D's own forms schema, which catches
wrong value types and misspelt event names, then checks the list above. Each
problem comes back as a failed assertion. The schema alone would pass a form
with no `method` or a dead tab: it accepts any property, and requires none.

What only a person can check is what needs the form running: open a record
whose parents and children have data, click each tab and see each list fill,
click each parent field and come back, double-click a child row, sort a list
by its header, move to the next record and see the lists follow, try Save
with a required field empty, and resize the window: the fields and lists
should grow with it, and it should stop shrinking while every field can still be read. Where a list is typed
into, also add a row, change a cell, delete a row, and then Cancel: the
record and its rows should all come back as they were.

Building many forms, generate them from a table-and-relation spec rather than
by hand, and run the checks on every form the generator writes. Build the
parents' and children's forms in the same pass, so every click-through has
somewhere to land.

Two of these cost a 4D crash each before they were written down.

### A modern copy of a form you already have

`Fnd_Dev_ConvertInputForm(->[Contacts])` saves `Input_Modern` beside `Input` and never
changes the original. The copy follows dark mode and is designed for Liquid Glass and
Fluent UI, so for 4D 21 R5 and later. Earlier versions open it too, with ordinary fields
further apart.

A converted field lists several styles in its CSS Class property, separated by spaces, such
as `LargeField Fnd_ThemeField Fnd_ThemeHeight`. Each sets something different, so they do
not conflict:

| Style | Comes from | Sets | Used on |
|---|---|---|---|
| `LargeField` (yours) | your original form | font and size | whatever had it before |
| `Fnd_ThemeField` | the converter | border and colours | every bordered field |
| `Fnd_ThemeHeight` | the converter | height, and text centred in it | single-line fields, and the labels, menus and buttons beside them |

A multi-line field has `Fnd_ThemeField` alone and keeps its own height. Both `Fnd_` styles
are in your `styleSheets.css`, where you can change them for every converted form at once.

`Fnd_ThemeHeight` is 24 for Liquid Glass, 19 for Fluent UI, which draws a field about 6
pixels taller, and 17 elsewhere.

**Do not type a height for these objects, or drag them taller or shorter, in the Form
editor.** That saves a height in the form, which overrides the style on every platform. The
**CSS** badge beside Height in the Property List shows that the value still comes from the
style. The height the editor shows may match none of the three, so judge it in the running
form.

Treat the copy as a starting point. Run it on the Mac and on Windows, in light and dark, and
look for narrow fields, whose text a rounded border may clip, and for labels and list columns
with no room to spare: Fluent UI text is about a fifth wider. To use the copy, name it with `Fnd_IO_InputFormName` in
`Fnd_Hook_IO_DisplayRecord`.

## Files in `Toolkit/`

| | |
|---|---|
| `Gen_IO_DisplayParent.4dm` | the parent display wrapper, for clickable parent fields only |
| `Gen_WindowTitle.4dm`, `Gen_GetFieldPtr_Name.4dm` | window titles, with the per-table override commented |
| `Gen_FormCheck.4dm` | the static form check of section 7, run through the watcher |

`Gen_*` are host-side project methods, not Foundation's API. Keep the names
this chapter uses, or rename the prefix to your project's and change every
call to match. Copy them into `Project/Sources/Methods/`, type their
parameters and register them in `folders.json` (section 2). They call Foundation's shared
`Fnd_Shell_CommandWrapper` and `Fnd_Gen_PositionR`, so they compile on 20 LTS
and 21 alike.

## Appendix: child lists on the MODIFY RECORD route

Included lists are documented for the `DIALOG` route only. A form that must
stay on `MODIFY RECORD` (chapter 12, section 6) can still list children, by
hand. Build them this way only where the `DIALOG` route is ruled out.

**State on a process object.** A `MODIFY RECORD` form has no `Form`, so the
listbox binds to a process object named for your project (`FPS`, `ACME`),
created by an init method called on the first line inside the `Your code`
markers of both `Fnd_Hook_IO_DisplayRecord` and `Fnd_Hook_IO_DisplayTable`:

```4d
// ACME_Init
var ACME : Object  // A process variable: one per process

If (ACME=Null)
	ACME:=New object
End if
```

Four properties per list, named from the table (drop underscores, lower-case
the first letter, capitalise what followed each underscore): for `LineItems`,
`FPS.lineItemsSelection`, `FPS.lineItemsCurrItem`, `FPS.lineItemsCurrItemPos`
and `FPS.lineItemsHighlighted`.

**The listbox.** A collection listbox on the list's tab page, bound to those
four properties (`dataSource`, `currentItemSource`,
`currentItemPositionSource`, `selectedItemsSource`), with `sizingX` and
`sizingY` set to `grow`. Name it `<ChildTable>-List`, each column
`<ChildTable>-<field or relation>` and each header `Header-<column name>`:
4D counts columns and headers as objects, and every name in a form must be
unique. Every column is `"enterable": false`: a listbox bound to an entity
selection writes through, so an enterable `This.product.ProductName` would
rename a product from the invoice. Columns show what the user reads,
`This.product.ProductName` rather than `This.Product_ID`; a date column takes
`"dataSourceTypeHint": "date"` with `"dateFormat": "systemShort"`, a Boolean
`"dataSourceTypeHint": "boolean"` with `"controlType": "checkbox"`. Make the
columns no wider in total than the listbox.

**Loading it.** At `On Load`, in the form method:

```4d
FPS.lineItemsSelection:=ds.LineItems.query("invoice.Invoice_ID = :1"; [Invoices]Invoice_ID).orderBy("LineItem_ID asc")
```

**Opening a row.** Only where the child table has an input form, the listbox
takes `"events": ["onDoubleClick"]` and a method; otherwise neither. The
position is 0 when no row is selected:

```4d
If (FPS.lineItemsCurrItemPos>0)
	USE ENTITY SELECTION(FPS.lineItemsSelection)
	GOTO SELECTED RECORD([LineItems]; FPS.lineItemsCurrItemPos)
	Fnd_IO_DisplayRecord(->[LineItems])
End if
```

A listbox of the form's own table never gets this handler: moving that
table's current record would discard the user's unsaved typing.
