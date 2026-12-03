# 4. Hooks and host methods

A **hook** is a method in your database that Foundation calls at a defined
moment, by name, with `EXECUTE METHOD`. If the method is absent Foundation
does something sensible. If present, it must be **shared** (the "Shared by
components and host database" attribute), or the call fails. Foundation creates
each hook it needs on first startup in an interpreted host, with the expected
parameters and a comment saying what it is for, so the easiest way to get one is
to let Foundation make it and then fill it in. Foundation Product Sales has a
working copy of every one.

A **host method** (`Fnd_Host_*`) is the same mechanism used the other way: a
small method Foundation needs you to have because a component cannot do the
thing itself. Foundation creates these too and you normally never edit them.

**Upgrading from Foundation 5?** Check every hook, host method and form by hand
rather than trusting the installer's proposals; `Release/UPGRADING.md`, section 4
of "From Foundation 5", describes a side-by-side way to do it.

## How a hook is laid out

Every hook Foundation creates has the same shape:

1. A header saying when Foundation calls it and what it is for.
2. In some hooks, lines Foundation owns that set variables for your code. The Find,
   Sort and Query Editor hooks set `$option_b` (True if Option, or Alt on Windows, was
   held down when the command was chosen), `$currentTable_ptr` and `$doAction_b`; the
   Modify Records hook sets `$currentTable_ptr` and `$doAction_b`.
3. Example code, commented out.
4. Your code, between `//MARK:- Your code` and `//MARK:- End of your code`, on the blank lines between the two rows of arrows (`//▼▼▼…` and `//▲▲▲…`) that mark the gap. Leave the arrows in place.
5. In some hooks, what Foundation does after your code: display its dialog, or 4D's
   editor when `$option_b` is True. It runs only while `$doAction_b` is True, so set it
   to False in your code to do something else instead, such as show your own dialog.

Write only between the markers. Foundation may update everything else in a later
release; see "When Foundation updates a hook" below.

## Shell

| Hook | Called | Use it to |
|---|---|---|
| `Fnd_Hook_Shell_Setup` | once at startup, before anything is shown | set the database name, version, copyright and URL with `Fnd_Gen_SetDatabaseInfo`; the About box history with `Fnd_Art_VersionHistory` |
| `Fnd_Hook_Shell_Startup` | after setup, while the startup dialog shows | your own startup code: number formats, defaults, opening a first window |
| `Fnd_Hook_Shell_InitPlugins` | at startup, single-user and server | activate plugins |
| `Fnd_Hook_Shell_VirtualStructure` | at startup | give tables and fields the names the user should see (`Fnd_VS_*`) |
| `Fnd_Hook_Shell_NavPalette` | each time the palette is built | `Fnd_Nav_AddButtonTable(->[Table]; …)` per table, `Fnd_Nav_AddButtonMethod("method"; "label"; …)` per command; Foundation then displays the palette |
| `Fnd_Hook_Shell_OpenTable` | before the Open Table dialog | restrict or reorder the tables offered |
| `Fnd_Hook_Shell_Find` | from the Find command | add the fields to offer for `$currentTable_ptr` (`Fnd_Find_AddField`, `Fnd_Find_AddMultiField`, `Fnd_Find_AddCustom`); Foundation then displays its Find dialog, or 4D's Query Editor when `$option_b` |
| `Fnd_Hook_Shell_Sort` | from the Sort command | the fields to offer, likewise; Foundation then displays its Sort dialog, or 4D's Order By editor when `$option_b` |
| `Fnd_Hook_Shell_QueryEditor` | from the Query Editor command | anything to do first; Foundation then displays 4D's Query Editor for `$currentTable_ptr`, or its own Find dialog when `$option_b`. It syncs the list window's selection before calling the hook |
| `Fnd_Hook_Shell_ModifyRecords` | from the Modify Records command | anything to do first; Foundation then displays its Modify Records dialog. To show your own batch-change dialog instead, set `$doAction_b` to False |
| `Fnd_Hook_Shell_Print` | from Print | your own print dialog or report |
| `Fnd_Hook_Shell_Administration` | from Administration | your own admin dialog |
| `Fnd_Hook_Shell_SpecialFunctions` | from Special Functions | `Fnd_List_AddItem` your own commands to its list |
| `Fnd_Hook_Shell_Quit` | just before `QUIT 4D` | last-moment cleanup; return True to allow the quit, False to abort it |

## Records and record windows

| Hook | Called | Use it to |
|---|---|---|
| `Fnd_Hook_IO_DisplayTable` | just before a list window opens | window title, type and size for a table (`Fnd_Wnd_*`), your process object's init |
| `Fnd_Hook_IO_DisplayRecord` | just before a record window opens | the same for a record: FPS sets "Invoice: 1234" here, and a fixed window for `[CompanyInfo]` |
| `Fnd_Hook_IO_InputFormMethod` | on every event of every input form | behaviour common to all your record windows |
| `Fnd_Hook_IO_OutputFormMethod` | on every event of a classic output form | likewise for classic list forms |
| `Fnd_Hook_IO_InputFormButton` | when an inherited button (Save, Cancel, First, Next…) is clicked, with the button name in lower case | validate before Save; return **False** to stop the default action |
| `Fnd_Hook_IO_OnValidate` | just before Foundation saves a record from an input form, with the table and the form's name | what a form did under `On Validate`; it cannot refuse the save (chapter 12) |
| `Fnd_Hook_IO_SelectionChanged` | whenever Foundation changes the current table's selection (find, sort, show all) | react to the new selection; `Fnd_Gen_CurrentTable` says which table |
| `Fnd_Hook_Rec_New` | when the user asks for a new record, with a pointer to the table | return True to let Foundation create it, False to handle it yourself |
| `Fnd_Hook_Rec_Delete` | before Foundation deletes; the `UserSet` set holds the records | return True for Foundation's warning and delete, False to handle it yourself |

## Lists, menus, output

| Hook | Called | Use it to |
|---|---|---|
| `Fnd_Hook_List_SetEditableLists` | at startup | name the 4D lists the user may edit in the list editor |
| `Fnd_Hook_Menu_UpdateMenuBar` | each time Foundation rebuilds the menu bar | enable, disable or add menu items |
| `Fnd_Hook_Out_RowStyle` | for every row a list window draws | return font, colour and style for the row from its record (chapter 5) |
| `Fnd_Hook_Out_ContextMenu` | on a right-click in a list window | add your own items to the menu (chapter 5) |
| `Fnd_Hook_SqNo_SetIDField` | when sequence numbers need a table's key field | return a pointer to it when it is not the first field |

## Host methods

| Method | Foundation uses it to |
|---|---|
| `Fnd_Host_ExecuteFormula` | run a formula text in the host's context (the `OK` variable, your methods) |
| `Fnd_Host_GetIntegerValue` | read a host variable by name |
| `Fnd_Host_GetFormProperties` | read the size of one of your forms |
| `Fnd_Host_ListToArray`, `Fnd_Host_ArrayToList`, `Fnd_Host_SaveList` | read, write and persist the host's 4D lists: localisation, editable lists, preferences |
| `Fnd_Host_GetPictureFromLibrary` | fetch a picture from the host's library by name |
| `Fnd_Host_IO_DisplayDialog` | show one of the host's dialogs |
| `Fnd_Host_Tlbr_ButtonClck`, `Fnd_Host_Tlbr_SetBtnPict` | toolbar callbacks for the classic output form |

Each of these is a few lines. If you delete one, delete its `Compiler_Fnd_Host_*`
method too; Foundation recreates both.

## When Foundation updates a hook

Each release may bring new hook templates. In an interpreted host, when Foundation
starts:

* **A hook you never edited** is offered for replacement by the installer and
  replaced when you choose Install.
* **A hook holding your own code** is never changed without you. It is listed in the
  **Review hook methods** window: your code on the left, and on the right Foundation's
  new template with your lines moved between the markers. For each hook choose:
  * **Keep My Version**: leave it as it is. You are not asked again until its template
    changes.
  * **Update**: write the right-hand side when you click OK.
  * **Merge by Hand**: write Foundation's new version at once and open it beside a
    temporary copy of your old code, so you can move your lines between the arrows
    yourself. Close both windows when you are done; the temporary copy is deleted.
    Cancel does not undo this.

  If you had changed Foundation's own lines, the proposal holds your whole method
  between the markers, commented out, and Update is unavailable: use Merge by Hand. Every method is backed up before it is written, in the Foundation Backups folder
  of your database, for 30 days. `Fnd_Dev_HookReview` reopens the window.
* **A hook whose parameters no longer match** what Foundation passes is reported at
  startup, not rewritten; update its `#DECLARE` yourself. `Release/UPGRADING.md` lists
  every such change by release.

Check what the window proposes before accepting it, above all when the hook came from
an older Foundation: a line of yours may be duplicated, or may now run before or after
Foundation's own code in a different order.

Host methods are different, because they hold no code of yours: one whose parameters are
out of date is rewritten without asking, with the previous code kept below it as a
comment, since the host would not compile otherwise.

A compiled host, a server and a remote client are never changed.
