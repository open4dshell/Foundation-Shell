//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_Remove (dict ID; key)

// Removes a key from a dictionary.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name

// Returns: Nothing

// Created by Rob Laveaux
// Modified by Gary Boudreaux on Dec 22, 2008
//   Corrected labeling of $2 in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text)

var $index_i : Integer


Fnd_Dict_LockInternalState(True)

If (Fnd_Dict_IsValid($dictionary_i))
	
	// Lookup the key and remove it from the dictionary
	$index_i:=Find in array(<>Fnd_Dict_Keys_at{$dictionary_i}; $key_t)
	While ($index_i#-1)
		DELETE FROM ARRAY(<>Fnd_Dict_Keys_at{$dictionary_i}; $index_i)
		DELETE FROM ARRAY(<>Fnd_Dict_Values_at{$dictionary_i}; $index_i)
		// Continue searching (useful if we specify a pattern to be matched)
		$index_i:=Find in array(<>Fnd_Dict_Keys_at{$dictionary_i}; $key_t)
	End while 
	
End if 

Fnd_Dict_LockInternalState(False)
