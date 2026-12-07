//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_Init

// Initializes both the process and interprocess variables used by the Virtual Structure routines.
// Designed to be called at the beginning of any Protected routines to make sure
//   the necessary variables are initialized.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 2, 2003
// Modified by Dave Batton on Jan 24, 2004
//   Updated to version 4.0.2 (skipped 4.0.1).
//   Initializes the new table and field arrays.
// Modified by Dave Batton on Sep 16, 2004
//   Updated the version number to 4.0.4.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_VS_Info method.
// Modified by Dave Batton on Feb 13, 2005
//   Added error handling to present a better error message for 4D 2004's strict naming rules.
// Modified by: Walt Nelson (2/11/10) - added * to SET TABLE TITLES & SET FIELD TITLES
// Modification : Vincent TOURNIER(12/9/11) to check for valid last field number
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

If (Fnd.VS=Null)  // So we only do this once per process. Built first: the session setup below uses it.
	Fnd.VS:=New object("OldErrorHandler_t"; ""; "CurrentTable_t"; "")  // Used by Fnd_VS_HandleError
End if 

If (Not(Bool(Storage.Fnd.VS.Initialized)))  // So we only do this once per session.
	Fnd_Gen_RunLoader("VS")
End if 
