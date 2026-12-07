//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Data","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Data_Init

// Initializes the state used by the data entry routines. Every Fnd_Data method
//   calls it, so it runs often and is safe to repeat.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Apr 27, 2004
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the Fnd_Data_Info method.
// Modified by Wayne Stewart, 2018-04-16 - Remove Fnd_Gen_ComponentCheck
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process

// ----------------------------------------------------

Fnd_Init  // All Init methods must include this method

If (Not(Bool(Storage.Fnd.Data.Initialized)))  // So we only do this once per session.
	Fnd_Gen_RunLoader("Data")
End if 

//MARK:- per process

If (Fnd.Data=Null)
	// One expression builds it and no other process can see it, so the Null
	//   test is enough here — unlike the shared object above.
	Fnd.Data:=New object("formatError"; 0)
	
End if 
