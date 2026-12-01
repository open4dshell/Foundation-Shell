//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ManageLayouts () --> $changes_o : Object

// Opens the Manage Layouts dialog (form Fnd_Out_ManageLayouts) modally, in the
//   calling process, and returns what the user deleted. Run it from
//   Fnd_Out_ViewOptionsApply with the palette hidden, never from the palette.

// Other open lists of the affected tables are not refreshed: they pick up a
//   change when they are next opened.

// Access: Private

// Parameters: None

// Returns:
//   $changes_o : Object : changed:Collection - the numbers of the tables something was deleted
//               for; reset:Collection - the tables whose settings were wiped, or whose
//               layout in force was deleted, so the list should return to Standard

// Created by Wayne Stewart (Claude) on 2026-10-16
// ----------------------------------------------------

#DECLARE()->$changes_o : Object

var $width_i; $height_i : Integer
var $formData_o : Object

$formData_o:=New object("changes"; New object("changed"; New collection; "reset"; New collection))

FORM GET PROPERTIES("Fnd_Out_ManageLayouts"; $width_i; $height_i)

Fnd_Wnd_Position(Fnd_Wnd_CenterOnScreen)
Fnd_Wnd_Title("Manage Layouts")
Fnd_Wnd_Type(Plain form window)
Fnd_Wnd_CloseBox(True)
Fnd_Wnd_OpenWindow($width_i; $height_i)

DIALOG("Fnd_Out_ManageLayouts"; $formData_o)
CLOSE WINDOW

$changes_o:=$formData_o.changes
