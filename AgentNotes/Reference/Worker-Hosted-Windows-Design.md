# Several windows in one worker: what Foundation would need

*Written 2026-11-18, from the EA_Invoices installation trial. A what-if, not
for 6.0. Design only: nothing here is built or prototyped, and every statement
about Foundation's behaviour is read from the source, not observed, unless it
says otherwise.*

## 1. Where the question came from

EA_Invoices (4D's depot example, see `Case-Study-EA_Invoices-Plan.md`) opens
every window from one worker:

```4d
CALL WORKER("Generic"; "W_Generic"; "CLIENTS"; $fl_Select)
```

`W_Generic` opens a form window and calls `DIALOG($dialog; $formData; *)`, so
the start-up screen, Settings and the three table lists are all non-blocking
dialogs in the process named `Generic`. A record opened from a list is one
more window in the same process (`Util_RecordInNewWindow`).

Foundation assumes the opposite: one process per window. For the trial the
three table lists were moved onto `Fnd_IO_DisplayTable`, each in its own
process, and the start-up screen and Settings were left in the worker (the
"hybrid"). This note records what it would take to leave such an application
as it is and still make its windows full Foundation windows.

## 2. What breaks today

Wayne's first experiments on 2026-11-18 added `Fnd_Gen_MenuBar` and
`Fnd_Menu_Window_Add` in `W_Generic`, `Fnd_Menu_Window_Add` and
`Fnd_Menu_Window_Remove` in `Util_RecordInNewWindow`, `Fnd_Gen_FormMethod` on
the start-up screen, and `Fnd_Shell_ExcludeFromQuit("Generic")`. Reading the
code those calls reach:

- **`Fnd_Menu_Window_Add` before `DIALOG`.** It runs outside any form, so
  `Current form window` is probably 0 and it falls back to
  `Fnd_Wnd_GetProcessWindowRef(Current process)`, which answers one window
  per process. A second window is likely registered under the first one's
  reference. Not tested.
- **`Fnd_Menu_Window_Remove` with no parameter** clears the newest entry of
  the *current process*, which in a worker is often not the window that is
  closing. Passing the window reference works today.
- **Close all and quit.** `Fnd_Gen_FormMethod` reads `Fnd_Wnd_CloseNow`, a
  flag per process. One request reaches whichever of the worker's windows
  next receives an event, not each of them.
- **Excluding the worker from quit** stops Foundation waiting for it, so a
  window with unsaved changes gets no chance to object.
- **Everything else is a process variable**: `Fnd_Gen_CurrentTable`,
  `Fnd_Gen_CurrentFormType`, the `Fnd_IO_*` names, the toolbar's state. One
  worker with five windows has one current table for all five.

The window registry from FND-54 (`Storage.Fnd.Wnd.windows`) already stores
both the window reference and the process number, so the cross-process side
is further along than the rest.

## 3. What has to move

| Today, per process | In one worker |
|---|---|
| Current table, form type, `Fnd_IO_*` names, toolbar state: process variables | An object per window (section 4) |
| Close and quit: a flag per process, polled in `Fnd_Gen_FormMethod` | `CALL FORM(window; …)` to each registered window |
| `MODIFY SELECTION`, `MODIFY RECORD`, a blocking `DIALOG` | `DIALOG(form; data; *)` only; one blocking call freezes every window |
| Current record and current selection | An entity and an entity selection held per window; two windows on one table cannot share a current record |
| Sets and named selections (`UserSet`, the `Fnd_Reltd` sets) | Entity selections held per window |
| Named form variables (`Fnd_Tlbr_Shortcut_*`, `Fnd_IO_*Button_i`) | Objects reached by name, with no variable; a named variable is shared by every window of the worker |
| Record locking between two windows | None inside one process; the ORDA stamp (optimistic locking) only |
| Transactions | One per process, so none per window |

## 4. The per-window object

Wayne's suggestion, 2026-11-18. 4Vet keeps a process object `V4`, 4Dtoday
keeps `T4`, and Foundation has its own (`Fnd`, read through
`Fnd_Shell_GetFndObject`). Each can hold one object per window:

```4d
V4.windows  // Object, keyed by window reference
V4.windows["1234"]:={window: 1234; table: ->[Clients]; formType: "output"; selection: $es; entity: Null; toolbar: {…}}
```

**Keyed object, not a collection.** The usual question is "the entry for this
window", which a key answers directly; a collection needs a query each time.
If order matters (stacking, the Window menu) keep a small collection of
references beside it.

**The entry is the form data.** This is what makes it cheap:

```4d
$entry_o:=New object("table"; $table_ptr; "formType"; "output")
$window_i:=Open form window($form_t; Plain form window)
$entry_o.window:=$window_i
V4.windows[String($window_i)]:=$entry_o
DIALOG($form_t; $entry_o; *)
```

Inside the form, `Form` is the entry. Outside it (a worker method, another
window, a menu method) `V4.windows[String($window_i)]` is the same object.
There is one reference, so nothing is copied and nothing has to be kept in
step.

**Finding the entry.**

- In a form or object method: `Form`, or the key `String(Current form window)`.
- In a method started by `CALL WORKER`: no form is executing and
  `Current form window` is 0. Pass the window reference as a parameter, or
  use `Frontmost window`. Menu methods use `Frontmost window`.
- One accessor hides the choice (working name `Fnd_Wnd_Context`): it returns
  the entry, and nothing else indexes the object directly.

**Lifetime.** Add at open, remove in `On Unload`, and purge against
`WINDOW LIST` from time to time, because a window lost to a runtime error
never runs `On Unload`. Entries hold entity selections, so a missed removal
is a memory leak and not only a stale row.

**Two layers.** A process variable is visible only inside its process, which
is the point for a worker but means other processes cannot read it. What the
Window menu, close-all and quit need stays in `Storage.Fnd.Wnd.windows`, as
shareable scalars: window, process, title. Entities and pointers cannot go in
a shared object. So `Storage` says which windows exist, and the per-process
object says what each one holds.

**It unifies the two models.** A process-per-window host is the same
structure with one key. One code path then serves both, and the state side
stops being a second mode. What remains different is in section 6.

## 5. Order of work

1. **`Fnd_Wnd_Context`.** Returns the entry for the running form's window,
   or the process's single entry when no form is running. The existing
   accessors (`Fnd_Gen_CurrentTable` and the rest) read through it. Callers
   do not change, because Foundation already hides this state behind
   accessor methods.
2. **Window as the key** wherever the registry is used: add, remove, close.
3. **Close and quit by `CALL FORM`** to each registered window. This is an
   improvement for the process-per-window model as well; FND-54 records that
   `POST OUTSIDE CALL` reaches only the frontmost window of a process.
4. **A non-blocking way to open `Fnd_Out`.** It is the nearest part already:
   its listbox reads `Form.listData`.
5. **An entity-based input form family.** `Fnd_IO_InputForm` is bound to a
   table and works on the current record, so it cannot follow. Navigation,
   save, cancel and the validation hook would be written again on an entity.
   This is the expensive step.

Steps 1 to 3 are small, stand on their own, and make a window hosted in a
worker a proper guest: menu bar, Window menu, close-all, quit. They would fix
the three faults in section 2. Steps 4 and 5 amount to an ORDA-only way of
running Foundation beside the classic one, and are 7.0-sized.

## 6. What cannot follow

- Classic `Output` forms and `MODIFY SELECTION`.
- Isolation. An `ALERT`, a `CONFIRM` or a runtime error in one window stops
  every window of the worker.
- A transaction per window.

## 7. Is it worth it

The gain from the whole of it is modest: Foundation fits hosts already built
this way, there are fewer processes, and windows can message each other with
`CALL FORM`. It gives nothing that a process-per-window host lacks.
Recommendation: do steps 1 to 3 after 6.0, and go further only if hosts built
around one worker turn out to be common.

## 8. Ticket

Created 2026-11-18 as **FND-110** (Task, To Do, no fix version), linked as
"relates to" FND-54 and FND-72. The text as filed:

> **Summary:** Foundation windows hosted in one worker (several windows per
> process)
>
> **Type:** Task, as FND-54 and FND-72 are. No fix version or component:
> the project sets neither. Marked "Not for 6.0" in the description.
>
> **Description:** A host that opens all its windows from one worker with
> `DIALOG(…; *)` cannot use Foundation's menu bar, Window menu, close-all or
> quit correctly, because Foundation's per-window state is kept per process.
> Found installing Foundation into EA_Invoices, 2026-11-18. Design in
> `AgentNotes/Reference/Worker-Hosted-Windows-Design.md`.
>
> **Scope of this ticket (steps 1 to 3 of the note):**
> - `Fnd_Wnd_Context`: one object per window, held in the process's `Fnd`
>   object and passed as the form data; existing accessors read through it.
> - The window reference is the key for `Fnd_Menu_Window_Add`,
>   `Fnd_Menu_Window_Remove` and the registry.
> - Close-all and quit ask each registered window by `CALL FORM`.
>
> **Out of scope, separate ticket if wanted:** a non-blocking `Fnd_Out`
> and an entity-based input form (steps 4 and 5).
>
> **Done when:** two Foundation-registered windows in one worker each show
> their own entry in the Window menu, each closes on close-all and on quit,
> and the existing process-per-window behaviour in FPS is unchanged.
>
> **Related:** FND-54 (window registry), FND-72 (View Options palette, a
> second window in a process).
