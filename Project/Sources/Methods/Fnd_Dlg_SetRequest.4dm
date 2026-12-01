//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_SetRequest ({default})

// Sets up the next dialog to allow the user to enter a value.  Optionally sets
//   the default value of the value.  Pass "*" as the default value to cause
//   the entry area to display bullets rather than text.

// Access: Shared

// Parameters: 
//   $inDefault_t : Text : The default value (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 10, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inDefault_t : Text)

Fnd_Dlg_Init

Fnd.Dlg.RequestDefault_t:="**"  // Leave it blank.
If (Count parameters>=1)
	If ($inDefault_t#"")
		Fnd.Dlg.RequestDefault_t:=$inDefault_t
	End if 
End if 
