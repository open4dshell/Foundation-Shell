# Usage notes

What the people using your application will notice in each release, written for
them. `UPGRADING.md` is the developer's side of the same releases.

Copy what applies into your own help, release notes or "What's new" page, and
edit it as you like. The text never names Foundation, its modules or its methods:
it says "the application", and names menus, windows and buttons as your users
see them. An item marked *If your application…* depends on a choice you make;
leave it out if you have not made that choice. Shortcuts are given for the Mac,
with the Windows equivalent in brackets.

A release with nothing your users would notice says so.

---

## 6.1.0-beta.1

### Fit Column Widths

**Select > Fit Column Widths** (Command-Option-R [Ctrl-Alt-R]) sizes every
visible column of a list to its title and the rows on its first few screens, so
nothing is cut off and no column is wider than it needs to be. No column takes
more than two-fifths of the list; picture columns keep their width. The same
command is a button on the **Columns** page of **View Options**.

### Where the spare width goes

When the columns of a list are narrower than its window, **View Options >
Appearance > Spare width** decides where the space left over goes: nowhere (as
before), to the last column, or to the widest text column. It is saved with the
list's other settings.

### Column widths that no longer fit

A column width you saved that is now wider than the list goes back to its
standard width instead of pushing the other columns out of sight. When the
columns supplied with a list change in a new version of the application, your
saved column order and widths for that list are set aside and the new standard
columns are shown.

### Choosing the toolbar's look

*If your application shows the Toolbar Appearance section of View Options.*

**View Options** has a new **Toolbar Appearance** section. Choose the icon set,
the button style, whether icons are in one colour or tinted, the toolbar's
background, and the colour scheme (light, dark, or following the system). The
choice applies at once to every open window and is kept for you alone; other
people using the same computer keep theirs. **Reset** returns to the
application's own settings.

### A tidier View Options palette

*If your application uses View Options.*

**View Options** has a new look: a plain panel, light or dark to match the
system, divided into sections. **Toolbar Appearance** and **List Appearance**
open and close with their triangles, and stay as you left them; a closed section
gives its room to the column list.

### New toolbar icons

*If your application uses the modern toolbar.*

The toolbar has new, sharper icons that follow the system's dark mode. There are
three sets to choose from in **View Options > Toolbar Appearance**: Modern,
Modern Light and Classic.

### Fixes

- Settings could occasionally return to their defaults when the application
  started. They no longer do.
- The application could fail to open when a settings file left by a much older
  version was damaged. It now opens.
