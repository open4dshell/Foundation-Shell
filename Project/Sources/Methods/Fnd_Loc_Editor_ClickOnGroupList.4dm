//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_Editor_ClickOnGroupList

// Called from the localization editor when a group item is clicked, or
//   when a higher-level list is clicked.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jun 11, 2004
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Form.Codes_c:=New collection

If (Form.GroupPos_i=0)
	OBJECT SET ENTERABLE(*; "Fnd_Loc_EditorGroupName_t"; False)
	Form.GroupName_t:=""

	OBJECT SET ENABLED(*; "Fnd_Loc_EditorDeleteGroupButton"; False)
	OBJECT SET ENABLED(*; "Fnd_Loc_EditorAddCodeButton_i"; False)

Else
	OBJECT SET ENTERABLE(*; "Fnd_Loc_EditorGroupName_t"; True)
	Form.GroupName_t:=Form.Groups_c[Form.GroupPos_i-1]
	HIGHLIGHT TEXT(*; "Fnd_Loc_EditorGroupName_t"; 1; MAXTEXTLENBEFOREV11)

	Form.Codes_c:=Form.GroupCodes_c[Form.GroupPos_i-1].copy()

	OBJECT SET ENABLED(*; "Fnd_Loc_EditorDeleteGroupButton"; True)
	OBJECT SET ENABLED(*; "Fnd_Loc_EditorAddCodeButton_i"; True)
End if

Form.CodePos_i:=0
LISTBOX SELECT ROW(*; "Fnd_Loc_EditorCodes_at"; 0; lk remove from selection)
Fnd_Loc_Editor_ClickOnCodesList
