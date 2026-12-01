//%attributes = {"invisible":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_EditorFilter

// Filters the list box's rows down to those in Form.allPreferences whose name
//   matches Form.filter. Form.allPreferences itself is not touched, so an edit
//   held on a row the filter hides is not lost when the filter changes.

// The selection cannot survive a change of the displayed collection, so it is
//   put back to nothing-selected.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-26
// ----------------------------------------------------

var $filter_t : Text

$filter_t:=Fnd_Text_StripSpaces(String(Form.filter))

If ($filter_t="")
	Form.preferences:=Form.allPreferences

Else
	Form.preferences:=Form.allPreferences.query("name = :1"; "@"+$filter_t+"@")

End if

// Only when something was selected. This runs on every keystroke in the
//   filter field, and resetting the page on each one would take the caret
//   out of the field being typed into.
If (Form.currentPreference#Null)
	Form.currentPreference:=Null
	FORM GOTO PAGE(1)
	OBJECT SET ENABLED(*; "btn_delete"; False)

End if
