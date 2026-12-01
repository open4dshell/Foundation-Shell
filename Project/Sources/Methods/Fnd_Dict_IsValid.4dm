//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_IsValid (dict ID) --> Boolean

// Checks whether a dictionary reference is valid.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID

// Returns: 
//   $isValid_b : Boolean : True if the dictionary reference is valid

// Created by Rob Laveaux
// Modified by Dave Batton on Sep 21, 2007
//   Removed second parameter. No longer displays error message if not valid.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer)->$isValid_b : Boolean

$isValid_b:=False

Fnd_Dict_LockInternalState(True)

// Check if the index is valid and the retain count larger than 0
If (($dictionary_i>0) & ($dictionary_i<=Size of array(<>Fnd_Dict_RetainCounts_ai)))
	$isValid_b:=(<>Fnd_Dict_RetainCounts_ai{$dictionary_i}>0)
End if 

Fnd_Dict_LockInternalState(False)

