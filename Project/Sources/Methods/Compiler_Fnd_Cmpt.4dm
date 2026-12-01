//%attributes = {"invisible":true,"folder":"Fnd_Cmpt","lang":"en"}
// ----------------------------------------------------
// Project Method: Compiler_Fnd_Cmpt

// Compiler variables related to the Foundation Compatibility routines.
// Part of the Foundation Compatibility component.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 16, 2003
// Modified by: Walt Nelson (12/23/09) added gCenterWind, gSafetyOn, gUpperWind
// WBS 29 October 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


// Process Variables
If (Fnd.Cmpt.Initialized=Null)
	var gCenterWind; gSafetyOn; gUpperWind : Boolean
	//C_BOOLEAN(Fnd.Cmpt.Boolean)
End if 
