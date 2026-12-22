# Foundation 6 Developer Guide

How to build a database on Foundation, the open-source application shell
component for 4D. This replaces the first forty pages of the Foundation 5.4
*Developer Reference Manual* (2011); the per-method reference that made up the
rest of that book is now generated from the method headers and published at
<https://foundation.open4dshell.com/docs/>. The guide is written in plain
Markdown so that the web site can render it as its own section, separate from
that reference.

| Chapter | Status |
|---|---|
| [1. Introduction](01-Introduction.md) — what Foundation is and is not, history, requirements, support | written |
| [2. How Foundation works](02-How-Foundation-Works.md) — component and host, modules, hooks, state, localisation, compiled versus interpreted | written |
| [3. Starting fresh](03-Starting-Fresh.md) — install, the database methods, tables and fields, forms, `Fnd_Hook_Shell_Setup`, first run | written |
| [4. Hooks and host methods](04-Hooks-and-Host-Methods.md) — every `Fnd_Hook_*` and `Fnd_Host_*`, what it is for | written |
| [5. List windows](05-List-Windows.md) — `Fnd_Out`: the list form, columns, layouts, View Options, row styles, context menu | written |
| [6. Input forms](06-Input-Forms.md) — building a data-entry form on `Fnd_IO_InputForm`, parents and children | written |
| [7. Preferences](07-Preferences.md) — `Fnd_Pref`, scopes, the Prefs Explorer | written |
| [8. Localisation](08-Localisation.md) — `Fnd_Loc`, the list triples, adding a language | written |
| [9. Licensing your application](09-Licensing-Your-Application.md) — `Fnd_Reg` and `Fnd_RegG` | written |
| [10. Logging](10-Logging.md) — `Fnd_Log`: enable and severity, named logs and destinations, configuration, flush and shutdown, the `[Fnd_Log]` table, the `cs.fnd.log` class | written |
| [11. Developer tooling](11-Developer-Tooling.md) — for contributors to Foundation itself: the `Fnd_FCS` Construction Set, the compile-check and test scheduler, the documentation writers, version adaptation, the command table, constants and the Constants module, building, and the third-party modules (Cannon Smith's Constants, DevSync and DevQuickOpen) | written |
| [12. Saving records, and forms shown with DIALOG](12-Saving-Records-and-DIALOG.md) — `Fnd_Hook_IO_OnValidate`, the optional `DIALOG` route and `Fnd_IO_UseDialog`, what changes under it, and how to see where a database stands | written |
| 13. Upgrading from Foundation 5 | see [Release/UPGRADING.md](../Release/UPGRADING.md) |

If an AI coding agent works on your database, point it at
`Agents/README.md` in this Guide. It tells the agent how to set the database up
for its work: find the Guide that matches your Foundation, install
[Host-AGENTS.md](Agents/Host-AGENTS.md) as the database's `AGENTS.md`, copy in
what it needs from the Toolkit, and get the compile check running. A built
Foundation carries this Guide and the Toolkit in its `Documentation` folder.

Conventions for anyone changing Foundation itself are in
[CONTRIBUTING.md](../CONTRIBUTING.md). The worked example throughout is
**Foundation Product Sales**, the demo database:
<https://github.com/open4dshell/Foundation-Product-Sales>.
