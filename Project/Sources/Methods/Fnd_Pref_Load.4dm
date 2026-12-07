//%attributes = {"invisible":true}
// ----------------------------------------------------
// Project Method: Fnd_Pref_Load

// Offers to create the host's [Fnd_Pref] table if it is missing, and loads the module's
//   strings. This is the part of Fnd_Pref_Init that is not thread-safe, so it runs through
//   Fnd_Gen_RunCooperative, once per session.

// It does not read the preferences. It may be running in a local process, and those must
//   not touch the data file: the server preferences would be missed.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-08
// ----------------------------------------------------

Fnd_Init  // May be running in its own process

If (Fnd_Gen_ConfirmCreateTable("Fnd_Pref"))  // Asked before the semaphore is taken: a dialog must not be held under it
	
	If (Not(Semaphore(Fnd_Pref_Semaphore; Fnd_Pref_SemaphoreTimeout)))
		Fnd_Pref_CreateTable
		CLEAR SEMAPHORE(Fnd_Pref_Semaphore)
		
	Else 
		Fnd_Gen_BugAlert("Fnd_Pref_Load"; "Timed-out waiting for the semaphore.")
	End if 
	
End if 

Fnd_Pref_Localize
