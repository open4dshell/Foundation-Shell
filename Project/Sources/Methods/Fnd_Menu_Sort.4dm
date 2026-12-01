//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_Sort

// Sorts the records for the current table.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on May 2, 2003
// Modified by Dave Batton on Mar 26, 2007
//   Modified so the Fnd_Shell component is no longer required.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Shell_Sort")=1)
	EXECUTE METHOD("Fnd_Hook_Shell_Sort"; *)
Else 
	
	If (Macintosh option down)  // Also works for the Windows' Alt key.
		Fnd_Menu_SortOrderEditor  // Display 4D's Order By Editor.
	Else 
		
		Fnd_Sort_Display  // Display Foundation's Sort dialog; it synchronises and refreshes a Fnd_Out list itself.
	End if 
End if 

