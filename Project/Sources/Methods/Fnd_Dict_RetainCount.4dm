//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_RetainCount (dict ID) --> Longint

// Returns the retain count for a dictionary

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID

// Returns: 
//   $retainCount_i : Longint : Retain count

// Created by Rob Laveaux
// Modified by Dave Batton on Sep 23, 2007
//   Added a default retain count to be returned if the reference is not valid.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer)->$retainCount_i : Integer

Fnd_Dict_LockInternalState(True)

$retainCount_i:=0  // DB070923

If (Fnd_Dict_IsValid($dictionary_i))
	$retainCount_i:=<>Fnd_Dict_RetainCounts_ai{$dictionary_i}
End if 

Fnd_Dict_LockInternalState(False)
