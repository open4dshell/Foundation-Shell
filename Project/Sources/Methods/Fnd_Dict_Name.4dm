//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_Name (dict ID) --> Text

// Returns the name of the dictionary.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID

// Returns: 
//   $name_t : Text : Dictionary Name

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer)->$name_t : Text

Fnd_Dict_LockInternalState(True)

If (Fnd_Dict_IsValid($dictionary_i))
	$name_t:=<>Fnd_Dict_Names_at{$dictionary_i}
End if 

Fnd_Dict_LockInternalState(False)
