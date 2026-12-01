//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Wnd_UseSavedPosition ({pref name})

// Tells the window routines we want to try to use a saved position.
// If no preference name is specified, the current process name is used.

// Access: Shared

// Parameters: 
//   $processName_t : Text : The name of the saved position (optional)

// Returns: Nothing

// Created by Dave Batton on Sep 17, 2003
// Modified by Dave Batton on Mar 17, 2004
//   Now the preference name is optional.
// WBS 30 NOV 2024: Swap to Var and Declare
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($processName_t : Text)

Fnd_Wnd_Init

If (Count parameters=0)
	$processName_t:=Current process name
End if 

Fnd.Wnd.PositionPrefName_t:=$processName_t