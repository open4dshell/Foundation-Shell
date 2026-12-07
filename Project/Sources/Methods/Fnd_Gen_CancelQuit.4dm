//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Gen_CancelQuit


// Call this to end Foundation's attempts to quit.


// Access: Shared


// Parameters: None


// Returns: Nothing


// Created by Dave Batton on Sep 17, 2003

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


Fnd_Gen_Init

Use (Storage.Fnd.Gen)
	Storage.Fnd.Gen.quitting:=False
End use 
