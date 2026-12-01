//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_SelectionChanged

// Call this whenever the current selection of records displayed in the output list changes.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 30, 2003
// Modified by Dave Batton on Feb 20, 2004
//   Added a call to Fnd_Grid_Update_Display if the Grid component is installed.
// Modified by Mike Erickson on Sep 28, 2005
//   Added a call to AL_TBL_UpdateArea if the AL_TBL component is installed.
// Modified by Dave Batton on Mar 3, 2006
//   Added a call to Fnd_Out_Update if the Fnd_Out component is installed.
// Modified by Mike Erickson on Sep 14, 2006
//   Added a call to Fnd_aa_IO_SelectionChanged before the AL_TBL_UpdateArea call.
//Modified by Mike Erickson on Sept 30, 2006
//   Added a call to AL_TBL_SetupSelection before Fnd_aa_IO_SelectionChanged.
// Mod by Wayne Stewart, (2022-04-21) - Removed irrelevant code
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $es : Object

Case of 
		
	: (Fnd_Out_Active && (Form#Null))  // Form is Null until the list's form is open, as when Fnd_Hook_IO_DisplayTable loads a selection
		If (Fnd_Shell_DoesMethodExist("Fnd_Hook_IO_SelectionChanged")=1)
			EXECUTE METHOD("Fnd_Hook_IO_SelectionChanged"; *)
		End if 
		$es:=Create entity selection(Fnd_Gen_CurrentTable->)
		Form.listData:=$es.copy()
		Form.searchPrevious:=Null  // The list no longer shows the last search, so the same text must run again
		If (OBJECT Get type(*; "Fnd_Out_Search")#Object type unknown)
			EXECUTE METHOD IN SUBFORM("Fnd_Out_Search"; "Fnd_Out_SearchClear"; *; False)  // Nor should the box still show it
		End if
		Fnd_Out_Update
		
		
	Else 
		If (Fnd_Shell_DoesMethodExist("Fnd_Hook_IO_SelectionChanged")=1)
			EXECUTE METHOD("Fnd_Hook_IO_SelectionChanged"; *)
		End if 
End case 
