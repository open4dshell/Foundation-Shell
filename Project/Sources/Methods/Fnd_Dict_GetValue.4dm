//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_GetValue (dict ID; key) --> Text

// Returns a value from a dictionary given a key

// Access: Private

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name

// Returns: 
//   $value_t : Text : The key's value as text

// Created by Rob Laveaux
// Modified by Gary Boudreaux on Dec 22, 2008
//   Corrected description of data type of $0 in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text)->$value_t : Text

var $index_i : Integer


Fnd_Dict_LockInternalState(True)

If (Fnd_Dict_IsValid($dictionary_i))
	
	// Lookup the key and get its associated value
	$index_i:=Find in array(<>Fnd_Dict_Keys_at{$dictionary_i}; $key_t)
	If ($index_i#-1)
		$value_t:=<>Fnd_Dict_Values_at{$dictionary_i}{$index_i}
	End if 
	
End if 


Fnd_Dict_LockInternalState(False)
