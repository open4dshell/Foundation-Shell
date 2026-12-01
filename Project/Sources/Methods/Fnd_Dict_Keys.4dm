//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_Keys (dict ID; ->keys array)

// Fills an array with the keys in a dictionary.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $array_ptr : Pointer : Text array

// Returns: Nothing

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $array_ptr : Pointer)

Fnd_Dict_LockInternalState(True)

If (Fnd_Dict_IsValid($dictionary_i))
	
	// Copy the array with the keys
	If (Type($array_ptr->)=Text array)
		COPY ARRAY(<>Fnd_Dict_Keys_at{$dictionary_i}; $array_ptr->)
	End if 
	
End if 

Fnd_Dict_LockInternalState(False)
