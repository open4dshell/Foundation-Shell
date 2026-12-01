//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_OpenTable

// Called when the user selects the Open Table command from the File menu.
// This is just a temporary placeholder.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Aug 31, 2003
// Modified by Dave Batton on Mar 23, 2004
//   Now calls the Open Table hook rather than Fnd_Shell_OpenTableDialog.
// Modified by Dave Batton on Mar 26, 2007
//   Modified so the Fnd_Shell component is no longer required.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Shell_OpenTable")=1)
	Fnd_Shell_Init
	Fnd.Shell.openTableShown:=False  // Hooks written for earlier versions display the dialog themselves.
	EXECUTE METHOD("Fnd_Hook_Shell_OpenTable"; *)
	
	If (Not(Bool(Fnd.Shell.openTableShown)))
		Fnd_Shell_OpenTableDialog
	End if 
	
Else 
	Fnd_Shell_OpenTableDialog
End if 

Fnd_Menu_EnableDisableItems  // To re-enable the menus when there is no table open.