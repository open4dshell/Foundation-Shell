//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Prnt","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Prnt_QuickReportEditor

// Displays 4D's built-in Quick Report Editor

// Access: Shared

// Parameters: None

// Returns: None

// Created by Dave Batton on Dec 1, 2003
// Modified by Dave Batton on Feb 5, 2004
//   Added a call to the new Fnd_Prnt_Init command.
// Modified by Dave Batton on Jun 16, 2004
//   Localized the error message.
// Modified by Dave Batton on Dec 16, 2004
//   Added a call to AUTOMATIC RELATIONS before displaying the report editor.
// Modified by Dave Batton on Mar 3, 2006
//   Added support for the Fnd_Out component.
// Modified by: Walt Nelson (2/23/10) - to use preserve automatic relations status
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

C_BOOLEAN($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)

GET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)

Fnd_Prnt_Init  // DB040205 - Added this. 

If (Is nil pointer(Fnd_Gen_CurrentTable))
	Fnd_Prnt_Alert(Fnd_Gen_GetString("Fnd_Prnt"; "SelectTableFirst"))  // DB040616
	
Else 
	If (Fnd_Out_Active)  // DB060303
		EXECUTE METHOD("Fnd_Out_SynchroniseSelection"; *)
	End if 
	
	SET AUTOMATIC RELATIONS(True; True)  // DB041216
	QR REPORT(Fnd_Gen_CurrentTable->; Char(1); *)  // Wayne Stewart 8/8/2026: Remove the extra boolan parameters //; True; True)
	SET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
End if 