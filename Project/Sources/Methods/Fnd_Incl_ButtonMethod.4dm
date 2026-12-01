//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_ButtonMethod

// The object method of an included list's buttons. Call it, alone, from the button's
//   object method. The button's name says which list and what it does: <list>-Add adds a
//   row (Fnd_Incl_AddRow), <list>-Edit opens the highlighted row (Fnd_Incl_EditRow) and
//   <list>-Delete deletes the highlighted rows (Fnd_Incl_DeleteRow). Fnd_Incl enables and
//   greys the buttons as the highlighted rows change.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE()

var $name_t : Text

If (Form event code=On Clicked)
	$name_t:=OBJECT Get name(Object current)

	Case of
		: ($name_t="Edit")
			Fnd_Incl_EditRow(String(Form.list))

		: ($name_t="Add")
			Fnd_Incl_AddRow(String(Form.list))

		: ($name_t="Delete")
			Fnd_Incl_DeleteRow(String(Form.list))

	End case
End if
