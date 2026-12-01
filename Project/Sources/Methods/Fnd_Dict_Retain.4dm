//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_Retain (dict ID)

// Increments the retain count for a dictionary.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID

// Returns: Nothing

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer)

Fnd_Dict_LockInternalState(True)

If (Fnd_Dict_IsValid($dictionary_i))
	<>Fnd_Dict_RetainCounts_ai{$dictionary_i}:=<>Fnd_Dict_RetainCounts_ai{$dictionary_i}+1
End if 

Fnd_Dict_LockInternalState(False)
