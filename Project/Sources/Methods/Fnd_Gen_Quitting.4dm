//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}

// ----------------------------------------------------
// Project Method: Fnd_Gen_Quitting ({$setQuittingStatus_b : Boolean}) --> Boolean

// Reports whether the application is shutting down, and optionally sets it.

// Getter and setter in one, on the usual Foundation pattern: called with no
//   parameter it reports, called with one it sets and then reports.

// Access: Shared

// Parameters:
//   $setQuittingStatus_b : Boolean : Sets the quitting state (optional)

// Returns:
//   $isQuitting_b : Boolean : The state after any change

// Created by Vincent Tournier (2011-12-08)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($setQuittingStatus_b : Boolean)->$isQuitting_b : Boolean

Fnd_Gen_Init

If (Count parameters=1)
	Use (Storage.Fnd.Gen)
		Storage.Fnd.Gen.quitting:=$setQuittingStatus_b
	End use 
End if 

$isQuitting_b:=Bool(Storage.Fnd.Gen.quitting)
