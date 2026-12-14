//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_SearchInput

// The Select window's search box: typing goes to Fnd_Slct_SearchRun, and the
//   focus ring shows round the whole box while it has the focus. While it has the
//   focus the list's type-ahead keys are turned off, so typing reaches the box.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

Case of
	: (Form event code=On After Keystroke)
		Fnd_Slct_SearchRun(Get edited text)

	: (Form event code=On Getting Focus)
		OBJECT SET VISIBLE(*; "Fnd_Slct_SearchRing_"+Choose(Is macOS; "mac"; "win"); True)
		OBJECT SET ENABLED(*; "Fnd_Slct_Type_@"; False)

	: (Form event code=On Losing Focus)
		OBJECT SET VISIBLE(*; "Fnd_Slct_SearchRing_"+Choose(Is macOS; "mac"; "win"); False)
		OBJECT SET ENABLED(*; "Fnd_Slct_Type_@"; True)
End case
