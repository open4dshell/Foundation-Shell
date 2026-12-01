//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_Editor_ClickOnCodesList

// Called from the localization editor when a lookup code is clicked, or
//   when a higher-level list is clicked.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jun 11, 2004
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

If (Form.CodePos_i=0)
	Form.LookupCode_t:=""
	Form.StringEN_t:=""
	Form.StringXX_t:=""

	OBJECT SET ENTERABLE(*; "Fnd_Loc_EditorLookupCode_t"; False)
	OBJECT SET ENTERABLE(*; "Fnd_Loc_EditorStringEN_t"; False)
	OBJECT SET ENTERABLE(*; "Fnd_Loc_EditorStringXX_t"; False)

	OBJECT SET ENABLED(*; "Fnd_Loc_EditorDeleteCodeButton_"; False)

Else
	Form.LookupCode_t:=Form.Codes_c[Form.CodePos_i-1]
	Form.StringEN_t:=Form.StringsEN_c[Form.GroupPos_i-1][Form.CodePos_i-1]
	Form.StringXX_t:=Form.StringsXX_c[Form.GroupPos_i-1][Form.CodePos_i-1]

	OBJECT SET ENTERABLE(*; "Fnd_Loc_EditorLookupCode_t"; True)
	OBJECT SET ENTERABLE(*; "Fnd_Loc_EditorStringEN_t"; True)
	OBJECT SET ENTERABLE(*; "Fnd_Loc_EditorStringXX_t"; True)

	HIGHLIGHT TEXT(*; "Fnd_Loc_EditorStringEN_t"; 1; MAXTEXTLENBEFOREV11)

	OBJECT SET ENABLED(*; "Fnd_Loc_EditorDeleteCodeButton_"; True)
End if
