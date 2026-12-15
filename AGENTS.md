# Foundation-Shell: instructions for AI agents

Foundation (Foundation Shell) is a 4D **component**: it runs inside a host
database whose tables and forms it never sees. This file is the single set of
instructions for any agent working here (Claude, Codex, Grok, Copilot or other).
`CLAUDE.md` only imports it, so edit this file, not that one.

`CONTRIBUTING.md` is the public contract: how a method is written, named,
documented and tested, and what a change must not break. Read it first. This
file does not repeat it; it adds what an agent needs on top, and where the two
differ on a point below, the difference is deliberate and this file wins for
agent work.

## Working rules

- **Ask, don't assume.** If a decision is unclear, ask.
- **One attempt on a compile error, then ask.** If the first fix fails, stop and
  hand it to the developer rather than thrashing.
- **Errors block, warnings do not.** Report warnings separately.
- **Preserve the catalog.** Leave `Project/Sources/catalog.4DCatalog` alone: do
  not edit, stage, commit, revert or restore it. 4D rewrites it while the
  project is open, and it is the developer's local state even when `git status`
  shows it. Never delete tables or fields casually; empty and rename them.
- **Do not silently revert, overwrite or omit concurrent developer edits.**
- **Keep the repository to source.** Do not commit `Data/`, `DerivedData/`,
  `Libraries/`, local preferences, generated caches or large binaries.
- **Follow the style of the file you are editing.** Preserve existing header
  blocks and avoid large stylistic rewrites the task does not need.
- **Write as a human will maintain it.** Prefer the shortest correct solution.

## The target is 4D 20 LTS

**The floor is 20.0 LTS.** The compile-check host is usually 20.9. The LTS line
never receives R-release features, so anything that arrived in an R release is
unavailable here, however old it looks. Almost every version defect found so far
came from forgetting this, because 4D's own documentation and version tables
invite the mistake.

| Feature | Arrived | Consequence here |
|---|---|---|
| Ellipsis `...` in `#DECLARE` | 20 R3 | variadic methods carry both forms; `Fnd_FCS_ToggleDeclarationBlocks` picks one at startup |
| `Try(expression)` | 20 R4 | **banned** (see Error handling) |
| Direct typing | 20 R4 | the `Compiler_*` typing entries are still **required** |
| `Try…Catch…End try` | 20 R5 | **banned** (see Error handling) |
| `Process info` | 20 R10 | no 20 LTS equivalent; use `Get process activity` through `Fnd_Shell_CommandWrapper` |
| `Process activity`, `Call chain`, `Application info` | renamed in 20 R10 | on 20 LTS they are `Get process activity`, `Get call chain` and `Get application info`; call them through `Fnd_Shell_CommandWrapper`, which accepts either name |
| Inline initialisation, `var $x : Integer := 0` (also Text, Collection and Object literals) | not on 20.9 LTS | **syntax error on 20.9 LTS**, compiles on 21 LTS (verified headless, 2026-12-10). Declare with `var`, assign on the next line |

**Never take a version claim from memory, a documentation heading or an existing
comment.** Check `Development/commands.json` for commands and
`Fnd_FCS_VersionCapabilities` for feature gates. Note that `Num(Application
version)` cannot express an R10 boundary: R10 encodes as `"A"`, so `Num("20RA")`
is 20.

Method and variable names cannot exceed **31 characters**. Class function names
and object properties are not limited.

## Language rules that differ from the usual advice

- **`return` is allowed only as the final statement of a method or function**,
  as the variadic methods end with `return $result`. No early returns and no
  guard clauses: put the work inside a positive `If`. Do not rewrite working
  blocks to change this.
- **No inline initialisation.** Write `var $count_i : Integer` then
  `$count_i:=0`. Initialisation on the `var` line does not compile on 20.9 LTS.
- **`&` and `|` by default; `&&` and `||` are mandatory where the right operand
  is only valid because the left is true** (a type or null guard). `&` and `|`
  evaluate both operands. Available since 19 R4, so version is never a reason to
  avoid them. This compiles cleanly either way, so a compile check will not
  catch it; the failure is a run-time error:

  ```4d
  // WRONG: the comparison runs for every value and throws when a non-date meets a date literal
  If ((Value type($v)=Is date) & ($v=!00-00-00!))

  // RIGHT: reached only when the value really is a date
  If ((Value type($v)=Is date) && ($v=!00-00-00!))
  ```
- **No operator precedence.** 4D evaluates strictly left to right, so a
  comparison followed by concatenation or arithmetic goes wrong:
  `If ($key=$base+".count")` compares `$key` with `$base` first, then adds text to
  a Boolean (run-time error 15). Parenthesise the right-hand side:
  `If ($key=($base+".count"))`, `If ($len>($n+1))`.
- **`#` honours the `@` wildcard, exactly as `=` does.** A guard such as
  `($name # $pattern) & ($name = $pattern)` can never be true; do not use `#`
  to mean "not literally identical" when an operand may contain `@`.
- **ALL-CAPS commands are procedures that return through an output parameter**
  (`WEB GET OPTION`, `GET PICTURE METADATA`); Mixed-Case commands are functions
  (`Position`, `Substring`). Treating a procedure as a function raises "4D was
  expecting a field or a variable or a parameter". Check the signature before
  first use.
- **Write commands in plain English** (`Position`, `HTTP Get`) and let the IDE
  add the `:Cnnn` token suffixes on save. Hand-typed tokens are error-prone.
- **Loop counters are a plain `$i`**, with no type suffix. Every other local
  keeps its suffix (see `CONTRIBUTING.md`).
- **Semicolons, not commas,** separate parameters and the entries of object and
  collection literals.

### Error handling: no `Try` / `Catch`

`Try(expression)` is 20 R4 and `Try…Catch…End try` is 20 R5. Neither exists in
20.x LTS, the floor. Code written with them does not compile here, so **do not
add them and do not "restore" them into code that looks as if it wants them.**
`Fnd_Gen_SilentError` is the component's only no-op method (shared, empty body,
also used as the close-box parameter of `Open window`). Do not create another.

```4d
var $oldHandler_t : Text
var $contents_o : Object

$contents_o:=Null                     // so a failure can be told from success
$oldHandler_t:=Method called on error
ON ERR CALL("Fnd_Gen_SilentError")
$contents_o:=JSON Parse($json_t)      // the one statement that may raise
ON ERR CALL($oldHandler_t)            // restoring is not optional
```

`ON ERR CALL` is not `Catch`. `Catch` unwinds; `ON ERR CALL` **resumes at the next
statement**, with whatever half-built state the failed statement left. So guard
the single statement that can raise, never a region, and test the result
afterwards. `Last errors` is empty once the handler is restored; where a caller
needs the error text, write a small named handler that records `Error`,
`Error method` and `Error line`, as `Fnd_FCS_CompilerCheckOnErr` does.

## Coding standards

- **Thread-safe by default.** Add no interprocess (`<>`) variables; use
  `Storage`, shared objects and `cs.<Module>` shared singletons. Ask before
  adding any new process variable. `CONTRIBUTING.md`, *State*, has the patterns.
- **Prefer ORDA and classes** for new and changed data access. Classic and ORDA
  may coexist during the transition; migrate deliberately.
- **No new deprecated APIs.** No 4D Internet Commands (`IT_`, `SMTP_`, `POP3_`)
  and no `WEB SEND` or `4DVAR` templating; use the transporter classes and
  current web patterns.
- **Naming.** Use the existing subsystem prefixes and suffixes and match the
  file you are editing. Classes are `PascalCase`, private ones `_lowercase`.
- **Never delete a Fnd method.** Empty it and set `_DeleteMe:=True` in the body,
  say so in the header, and leave removal to the maintainer. Do not fix bugs in
  a method carrying that marker.
- **Extend a helper, don't add a near-duplicate.** A trailing optional parameter
  on the existing routine beats a second method.
- **Signatures are contract** (`CONTRIBUTING.md`). A signature may grow with a
  trailing optional parameter or a widened type, never shrink. The typing entry
  in `Compiler_Fnd_*` must grow with it.
- **Init methods are never shared.** Expose a setter or an `_Info` key instead.
- **Register a new method** in `Project/Sources/folders.json`, or the IDE will
  not group it. Disposable probes are the exception (see Tests).
- **Every named worker or process** needs `Fnd_Shell_ExcludeFromQuit("<name>")`
  or Foundation quits slowly.
- **No event-code test in an object method that subscribes to one event**: it
  can never be false. Test the event code only where the object handles several.
- **Menus are built at run time** with `Fnd_List_AddItem`, never `menus.json`.
- **Host changes need consent.** No table, method or form goes into a host
  unasked; go through `Fnd_Gen_ConfirmHostChanges`.

## Method headers

`CONTRIBUTING.md`, *Writing a method*, gives the template and the tokens. The
points an agent most often gets wrong:

- **`Fnd_FCS_WriteDocumentation` parses the header** (with
  `Fnd_FCS_ParseParameterLine`) to write `Documentation/Methods/` and the IDE
  tooltip. A stale or malformed header produces wrong documentation, so treat
  it as part of the signature: change the parameters or return value, and you
  change `// Parameters:`, `// Returns:` and the call-syntax line.
- **The token is exactly `// Access:`.** `// Access Type:` does not match, and a
  method spelled that way loses its `Attributes:` line from the documentation
  (207 methods did until 2026-08-10). Check this if you copy an old header. The
  line must sit **above** `// Parameters:`; below `// Returns:` it is folded
  into the tooltip instead. Only its presence and position matter: the text
  after it is replaced by the live attributes. With none present, `"shared":true`
  in `//%attributes` means `Shared`, otherwise `Private`.
- Parameter names set the direction arrow in the output: `io…` is in and out,
  `out…` is out, anything else is in.
- `// Created by …` is the first line-start match that ends the documented
  header. History lines belong below it, never above.
- A fenced code block in the header prose is kept verbatim.
- **The header is usage only**: what to call, what to pass, what comes back, and
  behaviour a caller must know. Not why the code is shaped as it is, what it used
  to do, or what was rejected. Where a reason is needed, put a short note in the
  body beside the line it explains.
- **Never drop an existing change note from before 2026.** Rewriting a method
  whole is the easy way to lose them. Diff the header against the original.
- The line `// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release`
  sums up every change from 2026-08-01 to the 6.0.0 release. It is closed
  history: leave it as it is and never add it to a method that lacks it.
- **From 2026-12-02 dated change lines resume.** A change worth recording gets
  one terse line appended last in the `Created by` block, in the form
  `// <Name>, YYYY-MM-DD - what changed`. Keep one line per day and author and
  fold further same-day changes into it. A new method has a byline and no change
  line: `// Created by <Name> on YYYY-MM-DD`, with no model name.
- **No ticket or Issue number in a header**; it goes in the commit message.
- Mechanical edits (typing, renames, formatting), comment-only changes, temporary
  tests and probes, routine build-component changes and compiler declaration
  upkeep (`__BuildComponent`, `Compiler_Fnd_MethodParameters`) need no header line
  and no `aaaMods` entry.
- Record substantive changes in `Project/Sources/Methods/aaaMods.4dm`: newest
  first inside the current year's `Case of`, one terse comment per method, bare
  method identifiers, never below `End case`. Updating `aaaMods` itself needs no
  dated note in its own header. When retiring a method, comment out its existing
  `aaaMods` identifier and add a terse retirement note.
- After changing headers or class functions, regenerate the pages with
  `Fnd_FCS_WriteDocumentation` (no argument for all methods, or a method name or
  prefix; it can run inline for headless use through its fifth parameter) and
  commit `Documentation/Methods` with the change. **That folder is generated:
  never hand-edit or delete a page; fix the header instead.**
- Use "Foundation 6" in documentation branding. Older version numbers belong
  only in explicitly historical references.

### Variadic methods

`CONTRIBUTING.md` shows the two-form declaration block. In addition:

- **Everything the form needs goes inside its section**, not only the
  declaration. The classic form must declare its named locals with `var` and
  alias them from the numbered parameters, because nothing else creates them
  once `#DECLARE` is commented out.
- **The `C_XX` line takes numbered parameters only** (`$0`, `$1`, `${2}`). A
  named local there is invalid; declare it with `var` on the next line.
- **Write the body once**, using `${$i}` and `Count parameters`, which work under
  both forms. End with `return $result`, the permitted final-statement use.
- **Only one form is live at a time.** Which one is committed does not matter,
  since startup corrects it, but never leave both active or both commented.
- **Never cap a variadic signature.** Call-site analysis sees only Foundation's
  own usage, and several of these publish an open-ended contract to hosts.
- The toggle finds blocks by the markers alone, so a variadic method written
  **without** a block is left on whichever form it was typed in and breaks on the
  other version. A block missing its `// ---- ` section markers is reported in
  `$report_o.unmarked` and skipped.
- At the time of writing nine methods carry blocks: `Fnd_Gen_ButtonText`,
  `Fnd_Loc_FixButtonWidths`, `Fnd_Loc_FixLabelWidths`, `Fnd_Loc_GetString`,
  `Fnd_Log_AddEntry`, `Fnd_Msg_PackParameters`, `Fnd_Shell_OpenTableAdd`,
  `Fnd_Slct_SetFields`, `Fnd_Slct_Sort`.
- Version capabilities come from `Fnd_FCS_VersionCapabilities`, never from the
  project's `compilation_path`, which reports Direct typing on versions that
  have none.

## Tests and probes

`CONTRIBUTING.md`, *Tests*, gives the format. In addition:

- Tests are named `Test_Fnd_<Module>`, not `Fnd_Test_<Subject>`, deliberately: a
  `Fnd_Test_` name sorts into the middle of the method list, between `Fnd_Tbl_`
  and `Fnd_Text_`, where it is lost. One or two per module, not one per function;
  split a second only when the first becomes unwieldy.
- `Fnd_Test_Assert` and `Fnd_Test_End` are the harness, not tests, and keep
  their names. `Fnd_FCS_TestRunner` collects both namings, so older
  `Fnd_Test_<Subject>` methods still run while they exist.
- Order the sections as constructor and defaults, getters, setters (including
  rejection of bad values), public methods, validation, serialisation and
  deserialisation (round-trip them), clone or copy, then edge cases (empty
  input, null, boundaries). Make each section start from fresh state.
- These are unit tests. The behaviour that matters is Foundation running as a
  component inside a host, tested in the Foundation Product Sales demo host
  across the version and build matrix. A method's own `On Startup` never runs in
  a host, so anything that depends on it (the declaration toggles, for instance)
  cannot be verified from inside this project.
- **Disposable probes are `bbb_DELETE_<Name>`.** The prefix is deliberately not
  `Fnd_`, so it sorts to the top, says what to do with it, and is gitignored
  (`bbb_DELETE_*.4dm`; the pattern has no slash on purpose, since a slashed
  pattern is anchored to one directory). Keep probes out of `folders.json`.
  Delete the probe when it has answered its question; if it turns out to be worth
  keeping, rename it into the `Test_Fnd_` scheme and register it.

## Compile and test

- Use the `Fnd_FCS_SchedStart` scheduler: write `Resources/schedulerRequest.json`
  and read `Resources/schedulerResult.json`. Actions include `compile`, `test`
  (with `filter` or `method`) and `relaunch`; formats are in
  `AgentNotes/Reference/Scheduler-Port-Guide.md`. If the file route fails and the
  project exposes a compile-check web route, try that; the port is in the host's
  `settings.4DSettings` (the `port_number` attribute), never assume 8080.
- Which 4D is running decides what the compiler accepts. Read the 4D version from
  the compile-check result; do not infer it from the process list.
- For a syntax check trust `errorCount`; `syntaxCheckDone` only means the compiler
  finished. Compile reads 4D's in-memory state, so externally edited `.4dm` files
  need the project reloaded first.
- Externally edited sources never trigger a recompile in `BUILD APPLICATION`.
  Verify a build by the date of the compiled code, not by its success.
- Run a focused test after compiling whenever practical.

## Branches, commits and tracking

- This checkout is the development repository, `open4dshell/Foundation-Shell` on
  GitHub. The earlier history is archived privately.
- Work on a short-lived branch named `<issue>-<subject>`, lower case
  (`12-code-editor-macros`), or for its subject alone when there is no Issue
  (`hook-review`); never a `feature/` or `codex/` prefix. Say when a branch is
  cut and merge it back promptly. A large change gets its own branch before the
  first edit.
- Commit every relevant working-tree change, including small edits the developer
  made alongside yours. The catalog is the sole standing exception.
- When the work is verified, merge into `main` and delete the branch. `main` is
  protected against force-push and deletion. **Pushing is public: push only on the
  developer's word, and batch pushes.**
- New work is tracked in GitHub Issues. A change a host developer will notice
  starts with an Issue labelled `bug` or `enhancement`; internal work (tests,
  build tooling, `.gitignore`) needs none, and nor does a simple bug fix (a
  small defect with an obvious fix, made and verified in one sitting): its
  `NOTES-PENDING.md` item and commit message are the record. A bug a developer
  reported always gets an Issue, however simple the fix. Before coding,
  read the Issue and confirm the repository still matches its premise.
- Commit messages cite `#12`; the commit that completes the work says
  `Closes #12`. Opening, commenting on or closing an Issue is public: do it only
  on the developer's word, with concise evidence (commit, `errorCount`, warning
  count, focused test result).
- Older tickets are `FND-nn` on the maintainer's private Jira board. One that is
  worked on, or that the public needs, is first copied to an Issue by hand, its
  body ending "Was FND-nn", and the work then follows the Issue.
- A host-visible change gets an item in `Release/NOTES-PENDING.md` when it is
  built, updated alongside the commit. It is drained into `Release/UPGRADING.md`
  at release.

## Forms

`CONTRIBUTING.md`, *Forms*, states the house style: code on the objects, a thin
form method ending in `Fnd_Gen_FormMethod`, the dialog furniture, the 17-pixel
input and multi-page editors. Three dialogs written with all their logic in the
form method had to be redone: **never centralise dispatch on object name.**
Details it leaves out:

- Every interactive object gets its own file in `ObjectMethods/`, even a one-line
  call to a project method. Enable only the events that object handles.
- The form needs `onActivate` and `onCloseBox` for `Fnd_Gen_FormMethod`. See
  `Fnd_SqNo_Editor` for the shape.
- **Four ways to close**, because Return and Enter are different keys on the Mac
  and `defaultButton` answers Enter only: **Save** (rightmost, `defaultButton`
  true, `shortcutKey "[Enter]"`), **Cancel** (`action` cancel, `shortcutAccel`
  true, `shortcutKey "."`), **Trap Return** (`action` accept, `shortcutKey
  "[Return]"`) and **Trap Escape** (`action` cancel, `shortcutKey "[Esc]"`).
  Auxiliary buttons (for example *Save Now*, which saves without dismissing)
  continue leftward from Cancel.
- The two traps sit **off-form, immediately below the visible boundary**, with
  `sizingY` `move` and `focusable` false, labelled exactly "Trap Return" and
  "Trap Escape". The boundary is what `formSizeAnchor` plus `bottomMargin`, `Set
  Size` or an anchor object produces. `Fnd_Dlg_OSX_Dialog` is the reference
  (form height 99, traps at 100 and 122); `Fnd_Pref_Editor` puts them at 424 and
  446. **Do not park an off-form object anywhere else**: a trap at `left: -110`
  or far below the boundary cannot be found.
- Entry fields disable the Return trap while they hold the focus (`On Getting
  Focus` and `On Losing Focus` with `OBJECT SET ENABLED`), so a multi-line input
  can take a new line while the dialog still answers Return elsewhere. The close
  box behaves as Cancel.
- The 17-pixel input height is for the default font size; a field set to 24 point
  needs a height to suit it. A 21-pixel field beside a 17-pixel one looks like a
  mistake.
- **A scrollbar sits outside the input's width.** A multi-line text input with a
  vertical scrollbar does not include it: 4D draws it to the right, about 15 px.
  Make such an input about 15 px narrower than the space it fills, or it overhangs
  a neighbouring object. A 15 px difference of this kind is deliberate, not an
  error. `rightMargin` is measured from the rightmost object's edge: allow 20 px
  from a simple object and 35 px when it is a text area with a vertical scrollbar.
  **List boxes are the exception**: their scrollbar is drawn inside the width.
- Event names in `form.4DForm` must match 4D's schema exactly. A wrong name fails
  silently (`onAlternateClick`, not `onAlternativeClick`). Check
  `formsSchema.json` in the 4D bundle.
- Object names are unique across all pages; objects on page 0 show on every page.

### Input forms and legacy table forms

A host's data-entry form is table-bound and inherits `Fnd_IO_InputForm`, which a
project form cannot do. **New input forms therefore belong in `Project/Sources/
TableForms/`, deliberately.** Read `Guide/06-Input-Forms.md` before creating or
editing one: it covers where the form lives, the record handling it inherits,
and the parent-field and child-listbox patterns. These forms read their own
record classically and keep their state in a process object rather than `Form`:
classic for the form's own record, ORDA for anything else. The maintainer keeps
a longer private note, `Project/Sources/TableForms/Foundation-Input-Forms.md`,
with the reasoning; read it too if your checkout has it.

Any other form under `TableForms/` is an inherited legacy array-based form:
preserve its behaviour (stability over elegance), keep related arrays the same
size, check `Modified record` before closing, validate before saving, and do not
mix classic and ORDA within one such form. A current record can change under you
when another process queries the same table, so reload before `SAVE RECORD`.
New non-input forms go in `Forms/`.

## 4D quick reference

Declare, then assign; no inline initialisation. Semicolons separate arguments.

```4d
var $name_t; $key_t : Text
var $items_c : Collection
var $data_o; $status_o : Object
var $value_v : Variant
var $found_es : cs.CustomerSelection
var $entity_e : cs.CustomerEntity

$name_t:="Smith"
$items_c:=[]
$data_o:={name: "test"; count: 5}
$items_c.push($data_o)

For each ($key_t; $data_o)             // iterates property NAMES, not values
    $value_v:=$data_o[$key_t]
End for each

$found_es:=ds.Customer.query("name = :1 and age > :2"; $name_t; 18)
$entity_e:=$found_es.first()
If ($entity_e#Null)
    $entity_e.name:="New"
    $status_o:=$entity_e.save()
    If ($status_o.success=False)
        ALERT($status_o.errors[0].message)
    End if
End if
```

- Collections are 0-based, text positions 1-based. `For` loops use a plain `$i`.
- Null test an object or entity with `=Null` / `#Null`; read a type with
  `Value type`; read `Count parameters` once into `$numberOfParameters_i` when it
  is used more than once.
- `File("/RESOURCES/x")` and `Folder("/PROJECT/")` for paths; never hard-code
  one. In a component the path is the component's own; add `*` for the host's.
  A filesystem-path folder has no `.parent`: convert with `platformPath` and
  `fk platform path` first.
- Object keys are case-sensitive; key on `Lowercase(name)` where the spelling
  varies. A control character such as `Char(8)` compares equal to `""`, so test
  `Length`, not `=""`.
- Use `//MARK:` for navigable sections, `//TODO:` and `//FIXME:` for notes.
- Prefer the native command over a hand-written equivalent and keep the method as
  a thin wrapper, proving equivalence first (`CONTRIBUTING.md`, *State*).

## Modernisation principles

Foundation is being modernised for 4D 20 LTS and later, without breaking hosts.

1. **Preserve the public API.** `Fnd_<Module>_<Method>` names and signatures are
   the contract. Retain every one while refactoring.
2. **Modernise one module at a time**, never as a monolithic rewrite.
3. **LTS features only.** The floor is 20 LTS; R-release features are
   unavailable (see the table above).
4. **Class internals behind thin procedural wrappers.** Put the logic in a class
   and make the public method delegate to it.
5. **Replace interprocess variables** with singletons, `Storage` and process
   objects as each module is touched; replace legacy typing directives with `var`
   (keeping the `Compiler_*` entries).
6. **Keep `ON ERR CALL`**; `Fnd_Gen_SilentError` is the standard handler.
7. **Confirm equivalence by testing** before and after the change.

## Where to look

- `CONTRIBUTING.md`: the public contract.
- `4D-Method-Writing-Guide.md` and `CODING-PREFERENCES.md`: method and header
  format, parameter style, spelling of exposed names, tooling.
- `Guide/`: documentation for host developers. `Guide/11-Developer-Tooling.md`
  describes the shared `Fnd_Dev_` tools.
- `AgentNotes/README.md`: design notes behind the code.
- `Release/README.md`: the release process; `Release/UPGRADING.md`: host-facing
  changes by release.
