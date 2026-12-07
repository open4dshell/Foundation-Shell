//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_Init

// Builds the shared Storage.Fnd.Shell and the per-process variables used by the Fnd_Shell routines.
// The Shell routines are designed for use only within the Foundation Shell.  They have
//   not been designed to be useful in other projects.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 15, 2003
// Modified by Dave Batton on Jan 24, 2004
//   Updated to version 4.0.2.
// Modified by Dave Batton on Jun 7, 2004
//   Updated to version 4.0.3.
//   Added special handling for the <>Fnd_Shell_NoQuitProcessNames_at array.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Shell_Info method.
// Modified by Wayne Stewart, 2018-04-16 - Remove multiple calls to Fnd_Gen_ComponentCheck
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

Fnd_Shell_InitStorage  // Calls Fnd_Init and makes Storage.Fnd.Shell

If (Not(Bool(Storage.Fnd.Shell.Initialized)))  // So we only do this once per session.
	Fnd_Gen_RunCooperative("Fnd_Shell_Localize")  // Reads the lists, which is not thread-safe
	
	Use (Storage.Fnd.Shell)
		Storage.Fnd.Shell.Initialized:=True  // Set last, so another process does not ask for a string that is not there yet.
	End use 
End if 

If (Fnd.Shell=Null)  // So we only do this once per process.
	// The tables added for the Open Table dialog: a pointer and its name, in step. A nil pointer is held as Null.
	Fnd.Shell:=New object("TablePtrs"; New collection; "TableNames"; New collection)
End if 
