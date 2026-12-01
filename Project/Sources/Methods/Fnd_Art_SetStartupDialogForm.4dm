//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Art","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Art_SetStartupDialogForm (form name) -> form name

// Allows the developer to specify the form to display during startup.

// Access: Shared

// Parameters: 
//   $inFormName_t : Text : The name of the form

// Returns: Nothing

// Created by Dave Batton on Dec 15, 2003
// Modified by Gary Boudreaux on Dec 21, 2008
//   Corrected parameter list in header
// Mod by Wayne Stewart, (2019-10-26) - Fnd-6
// Also now returns name
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inFormName_t : Text)->$startupFormName_t : Text

Fnd_Art_Init

If (Count parameters=1)
	Use (Storage.Fnd.Art)
		Storage.Fnd.Art.StartupFormName:=$inFormName_t
	End use 
End if 

$startupFormName_t:=Storage.Fnd.Art.StartupFormName
