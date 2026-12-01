# Foundation

Foundation (also known as Foundation Shell) is an application shell component
for [4D](https://us.4d.com). It gives a 4D developer a working application
skeleton — menus, windows, toolbars, navigation, record display, find, sort,
lists, preferences, localisation, logging, dialogs, passwords, sequence numbers
and a virtual-structure layer — so that the developer's own tables and forms can
be built on top of it.

Foundation was created by Dave Batton in 1993 and developed by Walt Nelson from 2008.
It was assigned to Wayne Stewart in September
2026 for release as open source. Foundation 6 is released under the
[MIT licence](LICENSE); the chain of title is in [PROVENANCE.md](PROVENANCE.md).

**Status: 6.0.0-rc.1, release candidate (27 November 2026).** The repository goes
public on 1 December 2026. Home page: <https://foundation.open4dshell.com>.

## Requirements

The floor is **4D 20 LTS**. Each release ships four notarised builds of the
compiled component, all from the same commit:

| Target | 4D |
|---|---|
| `20L` | 20 LTS |
| `20R` | 20 R (20 R10) |
| `21L` | 21 LTS |
| `21R` | 21 R (the latest R) |

Each target ships twice: a DMG for macOS (code signed, notarised) and a ZIP of
the same component for Windows. The compiled component runs on both platforms.

## Installing the component

1. Download the DMG (macOS) or ZIP (Windows) for your 4D from
   <https://foundation.open4dshell.com> and copy `Foundation.4dbase` into your
   project's `Components/` folder (SHA-256s are published beside the files), or
2. declare it in `Project/Sources/dependencies.json` once the GitHub releases
   carry the zipped component (4D 20 R6 and later), or
3. use this repository itself as an interpreted component for development.

A host database supplies a few `Fnd_Host_*` methods that Foundation calls back
(lists, pictures, formulas) and may add `Fnd_Hook_*` methods to customise
behaviour; `Guide/` is the developer guide (start with
`Guide/README.md`); `Toolkit/` holds optional host utility methods
that work with Foundation but are not part of it, such as the helpers the
guide's input-form chapter uses. The
demo database,
**Foundation Product Sales**, shows a complete host and runs as soon as it is
cloned: <https://github.com/open4dshell/Foundation-Product-Sales>.

Upgrading from Foundation 5? Read [Release/UPGRADING.md](Release/UPGRADING.md)
first: it lists every change a host must act on, release by release.

## Modules

Methods are grouped by module prefix. The main ones:

| Prefix | Module |
|---|---|
| `Fnd_Gen` | General: initialisation, component registration, utilities (required) |
| `Fnd_Shell` | The application shell: startup, menus, quit |
| `Fnd_Menu`, `Fnd_Tlbr`, `Fnd_Bttn` | Menus, toolbars, button pictures |
| `Fnd_Wnd`, `Fnd_Nav`, `Fnd_IO`, `Fnd_Rec` | Windows, navigation, input and output forms, records |
| `Fnd_Find`, `Fnd_Sort`, `Fnd_List` | Finding, sorting, lists |
| `Fnd_Out` | Output (list) forms and their view options |
| `Fnd_Pref`, `Fnd_Loc`, `Fnd_VS` | Preferences, localisation, virtual structure |
| `Fnd_Dlg`, `Fnd_Msg`, `Fnd_Art` | Dialogs, progress messages, About box and artwork |
| `Fnd_Log`, `Fnd_Pswd`, `Fnd_SqNo`, `Fnd_Date`, `Fnd_Text` | Logging, passwords, sequence numbers, dates, text |
| `Fnd_Reg` | Licensing for the *host developer's* application (optional; see its headers) |
| `Fnd_FCS` | Build-time tooling for Foundation's own developers: compile check, test runner, documentation writer, version adaptation, component build ([Guide chapter 11](Guide/11-Developer-Tooling.md)) |
| `Constants` | Cannon Smith's module for writing user constants from code; `Fnd_FCS_Constants` uses it to generate `Resources/Foundation Constants.xlf` |

Each module has an `Fnd_<Module>_Init` and an `Fnd_<Module>_Info` method. Every
method opens with a header comment describing how to call it.

## Building the component yourself

Open `Project/Foundation 6.4DProject` in the target 4D and run `__BuildComponent`.
It reads the version from `Resources/InfoPlist.json`, chooses the build settings
in `Release/BuildSettings/` for the running 4D, and writes
`Builds/Components/Foundation-<target>/`. The full procedure, the release record
and the upgrade notes are under [Release/](Release/).

## Contributing

[CONTRIBUTING.md](CONTRIBUTING.md) is the contract: how a method is written,
named, documented and tested, what counts as a breaking change, and what must
never be removed. Read it before your first change.

## Reporting problems

Report problems in the Issues of this repository; the form asks for the 4D
version, the target, compiled or interpreted, and the platform. Questions and
discussion are welcome on the [4D forum](https://discuss.4d.com). Report a
security problem privately, as [SECURITY.md](SECURITY.md) describes.

## Artwork

`Artwork/logos/` holds the logo as SVG and a 1024 px PNG. The icon masters
(`.icns`, `.ico`, the full-size renders and the icon set) are published as an
artwork archive on the release page rather than carried in every clone.

## Credits and licence

 - Created by Dave Batton (1993–2008). 
 - Developed by Walt Nelson (2008–2026).
 - Maintained by Wayne Stewart (2026–). 
 - Many community developers
contributed to Foundation 5; their names are in the method headers and in
`aaaMods`, which are kept intact as the modification history.

Foundation includes and depends on work by **Cannon Smith** (Synergy Farm
Solutions):

 - the **Constants** module (`Constants_*` methods), which writes Foundation's
   user constants file and ships inside the component with his attribution,
   and his **Object** module, on which `Fnd_Obj_SaveToFile` is based;
 - **DevSync** (<https://github.com/cannonsmith/DevSync>, MIT), which keeps the
   `Fnd_FCS` folder in step across the maintainer's projects and is the reason
   that folder is organised as it is;
 - **DevQuickOpen** (<https://github.com/cannonsmith/DevQuickOpen>, MIT), the
   Open Quickly window Foundation 6 was written with.

DevSync and DevQuickOpen are not distributed with Foundation;
`Guide/11-Developer-Tooling.md` says how each is used.

Three modules of Foundation began as other people's components and were
absorbed, with their authors' headers kept, in Dave Batton's time:

 - `Fnd_Tlbr` and `Fnd_Bttn` are built on **Mark Mitchenall**'s Toolbar
   Component and rollover component (© 2001–2002 mitchenall.com), used with
   permission;
 - `Fnd_Date_Calendar` and the calendar pop-up come from **Tom Dillon**'s Date
   Entry component;
 - `Fnd_Dict` is **Rob Laveaux**'s dictionary module. It is unchanged in 6.0 and still works; new code is
   better served by 4D's native objects and collections.

Single routines contributed by Arnaud de Montard, Owen Watson, Peter Bozek,
Marco Bernasconi, Jérôme Pupier, Vincent de Lachaux and Jean Pierre Ribreau
are credited in the headers of the methods built on them.

Copyright © 1993–2008 Dave Batton, 2008–2026 Walt Nelson,
2026 Wayne Stewart. Released under the MIT licence; see [LICENSE](LICENSE).

Contact: <wayne@4dtoday.com>
