//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_Update ({$list_t : Text})

// Reloads an included list, or every list attached on the current form, keeping the
//   highlighted rows and the sort. Foundation does this when the input window is
//   activated; call it after changing children from code.

// Access: Shared

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name (optional: every list when omitted)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($list_t : Text)

var $name_t : Text

Fnd_Incl_Init

If (Form#Null)
	Case of
		: (Count parameters=0)
			If (Form.Fnd_Incl#Null)
				For each ($name_t; Form.Fnd_Incl)
					Fnd_Incl_Update($name_t)
				End for each
			End if

		: (Fnd_Incl_List($list_t)=Null)
			Fnd_Gen_BugAlert("Fnd_Incl_Update"; "No included list named "+$list_t+" is attached on this form.")

		: (Fnd_Incl_InSubform($list_t))
			Fnd_Incl_Load($list_t)

		Else
			EXECUTE METHOD IN SUBFORM($list_t; "Fnd_Incl_Load"; *; $list_t)  // The list is in its subform
	End case
End if
