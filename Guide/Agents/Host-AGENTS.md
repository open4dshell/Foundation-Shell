# <Database name>: instructions for AI agents

> **For the developer: this is a template.** An agent pointed at the Guide
> installs it by following `Agents/README.md` beside it. To install it yourself,
> copy it to the root of a 4D project that uses Foundation 6 as a component and
> name it `AGENTS.md`. For Claude Code, also add a `CLAUDE.md` containing the
> single line `@AGENTS.md`. Put your database's name in the heading, fill in the
> angle-bracket parts under "This database", delete this paragraph, and add your
> own project rules after the Foundation sections.

This database runs on **Foundation 6**, an application-shell component for 4D.
Foundation owns the shell: startup and quit, menus, the navigation palette,
list windows, record windows, Find and Sort, preferences, localisation and
logging. Your work is the tables, the forms, the hook methods and the
business logic. Before you write code that opens a window, shows a dialog,
stores a setting or puts up an alert, look for the Foundation method that
already does it.

## This database

- 4D version: <for example 20 LTS or 21 LTS>. Check every command against that
  version. Features from an R release are not in the LTS line.
- Foundation: `<path to the component's Documentation folder, for example
  Components/Foundation.4dbase/Contents/Documentation>`. It holds three
  things that match the code this database runs:
  - `Methods/`: the method reference, one Markdown page per method;
  - `Guide/`: the developer guide. Each chapter is listed below beside the
    work it covers;
  - `Toolkit/`: host-side helper methods to copy in (Guide chapter 6, *Files
    in `Toolkit/`*).

  Read these rather than the copies on GitHub, which may be for another
  version.
- Foundation Product Sales (FPS), at
  <https://github.com/open4dshell/Foundation-Product-Sales>, is a complete host
  with every hook filled in. Copy from it when you need an example.

## The component boundary

Foundation cannot see this database's tables, forms or lists. It reaches them
through pointers you pass and through two families of host methods, called by
name:

- **`Fnd_Hook_*`**: where you customise behaviour. Foundation calls each one at
  a fixed moment and has a default for when it is missing. Write your code
  **only** between `//MARK:- Your code` and `//MARK:- End of your code`, on the
  lines between the `//▼▼▼` and `//▲▲▲` rows. Foundation may rewrite everything
  outside those markers in a later release.
- **`Fnd_Host_*`**: plumbing Foundation needs. Leave them as Foundation wrote
  them.

Every hook and host method must be **shared** ("Shared by components and host
database"). If it isn't, the call fails at run time and the compiler won't
catch it. Each has a `Compiler_*` typing method beside it. Change a hook's
parameters and you change its `Compiler_*` entry too.

Only Foundation's hooks and host methods are named `Fnd_*`. Give the methods
you write the database's own prefix.

## Where each kind of work goes

| Task | Do this | Guide |
|---|---|---|
| Name, version, copyright, URL | `Fnd_Gen_SetDatabaseInfo` in `Fnd_Hook_Shell_Setup` | ch. 3 |
| Startup code, defaults, first window | `Fnd_Hook_Shell_Startup` | ch. 4 |
| Navigation palette buttons | `Fnd_Nav_AddButtonTable`, `Fnd_Nav_AddButtonMethod` in `Fnd_Hook_Shell_NavPalette` | ch. 4 |
| Menu commands | `Fnd_List_AddItem` in `Fnd_Hook_Shell_SpecialFunctions`, or `Fnd_Hook_Menu_UpdateMenuBar`. Menus are built at run time, never in `menus.json` | ch. 4 |
| Open a table's list | `Fnd_IO_DisplayTable(->[Table])` | ch. 5 |
| List window columns | `Fnd_Out_Active(True)`, then `Fnd_Out_Table` and `Fnd_Out_AddField` in `Fnd_Hook_IO_DisplayTable`, one `Case` per table | ch. 5 |
| Row colours, context menu | `Fnd_Hook_Out_RowStyle`, `Fnd_Hook_Out_ContextMenu` | ch. 5 |
| Pick a record from a list | `Fnd_Slct_Table`, `Fnd_Slct_AddField`, then `Fnd_Slct_Record(->[Table])` | ch. 5 |
| A table's input form | a table form, `TableForms/<n>/Input/`, inheriting `Fnd_IO_InputForm` | ch. 6 |
| Child records on an input form | an included list (`Fnd_Incl_Table`, `Fnd_Incl_AddField`, `Fnd_Incl_Attach`), never a listbox of your own | ch. 6 |
| Check before Save, able to refuse | `Fnd_Hook_IO_InputFormButton`, return False | ch. 6 §6 |
| Code that runs as a record saves | `Fnd_Hook_IO_OnValidate` (cannot refuse) | ch. 12 |
| New-record defaults, veto a delete | `Fnd_Hook_Rec_New`, `Fnd_Hook_Rec_Delete` | ch. 4 |
| Find and Sort fields offered | `Fnd_Hook_Shell_Find`, `Fnd_Hook_Shell_Sort` | ch. 4 |
| Remember a setting | `Fnd_Pref_Get<Type>` / `Fnd_Pref_Set<Type>`, names prefixed with the database's own tag | ch. 7 |
| User-visible text | `Fnd_Loc_GetString(list; key)` from a key list plus one list per language | ch. 8 |
| Logging | `Fnd_Log_AddEntry` | ch. 10 |
| Alerts and confirms | `Fnd_Dlg_*` | method reference |
| Open any other window | `Fnd_Wnd_*`, never `Open window`, so positions are remembered and quit can close it | ch. 2 |
| Any new process or worker | `Fnd_Shell_ExcludeFromQuit("<process name>")`, or quit waits for it | method reference |

If a task isn't in this table, search the method reference by module prefix
before writing anything: list `Methods/Fnd_Out_*` in the Documentation folder above. Modules are
listed in Guide chapter 2.

## Input forms

Read Guide chapter 6 in full before you create or edit an input form. On these
points it overrides general 4D guidance, including any 4D agent templates
installed in this project:

- An input form is a **new table form** in `Project/Sources/TableForms/<n>/Input/`.
  `<n>` is the table **number** from `catalog.4DCatalog`, not its name.
- The form's own record is read **classically** (`[Table]Field`). Related data
  is read with ORDA.
- The form subscribes to **all eight events** the chapter lists, whether it
  handles them or not.
- A method file is bound only by its `method` property in `form.4DForm`. An
  object receives only the events in its own `events` array. Neither mistake
  shows up in a compile.
- Objects are named `Table-Field`.

## Checking your work

A clean compile proves little here. Most Foundation wiring is by name, and the
compiler does not see it. Check in this order:

1. **Compile.** If `Fnd_Dev_SchedStart` is running (call it from `On Startup`),
   write `{"action": "compile"}` to `Resources/schedulerRequest.json`, then read
   `Resources/schedulerResult.json`. Trust `errorCount`, not `syntaxCheckDone`.
   If no result appears within about 15 seconds, 4D or the watcher isn't
   running. Stop and say so. Otherwise run `Fnd_Dev_CompilerCheck`, which puts
   the result on the pasteboard.
2. **Forms.** For each form you built, run the Toolkit's `Gen_FormCheck`:
   `{"action": "test", "method": "Gen_FormCheck", "parameters": ["<Table>", "<Form>"]}`.
   Each problem comes back as a failed assertion. Then run `Fnd_Dev_SanityCheck`. It checks every form against 4D's
   schema, events enabled against events handled, and what breaks under
   `DIALOG`. Treat each `error` finding as a failed compile.
   <!-- TODO before shipping: confirm {"action": "sanity"} reaches Fnd_FCS_SanityRun from a host's watcher, and document it here if it does. -->
3. **Tests.** Write test methods as shared methods that call
   `Fnd_Test_Assert($ok_b; $message_t)` and end with `Fnd_Test_End`, then run
   them with `{"action": "test", "methods": ["<Prefix>_Test…"]}`. A test that
   opens a dialog hangs the test action without an error, so pass a silent
   flag to anything that might report.
4. **Run it.** Behaviour that depends on the component running is only proven
   in the running application. Tell the developer what to open and click, and
   what they should see.

Externally edited `.4dm` files reach 4D only after `RELOAD PROJECT`. The
compile action does that for you. Edits to the Foundation component itself need
4D restarted.

## Changing this database

- **Let Foundation add its own methods, tables and forms** through its
  installer (`Fnd_Shell_Installer`) or `Fnd_Dev_Configurator`. Don't copy them
  in by hand.
- **After a Foundation upgrade**, hooks holding your code are offered in the
  hook review window (`Fnd_Dev_HookReview`). The developer decides there.
  Leave the hook for them rather than merging it yourself.
- **`Documentation/Methods`** in this database is written by
  `Fnd_Dev_WriteDocumentation` from method headers. To change a page, fix the
  header and regenerate.
- **Foundation's methods are a dependency.** Use them as they are. If one is
  wrong, describe the defect to the developer for an Issue at
  <https://github.com/open4dshell/Foundation-Shell/issues>.
