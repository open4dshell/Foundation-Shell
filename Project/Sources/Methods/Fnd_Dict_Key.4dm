//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_Key (dict ID; key number) --> Text

// Returns the nth key from a dictionary.

// Access: Private

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $index_i : Longint : Key number

// Returns: 
//   $key_t : Text : The key's value as text

// Created by Rob Laveaux
// Modified by Gary Boudreaux on Dec 22, 2008
//   Corrected description of data type of $0 and data type and description of $2 in header
//   Added assignment of $2 to $index_i before it is used
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $index_i : Integer)->$key_t : Text

Fnd_Dict_LockInternalState(True)

If (Fnd_Dict_IsValid($dictionary_i))
	
	// Return the value of the nth key
	If (($index_i>0) & ($index_i<=Size of array(<>Fnd_Dict_Keys_at{$dictionary_i})))
		$key_t:=<>Fnd_Dict_Keys_at{$dictionary_i}{$index_i}
	End if 
	
End if 

Fnd_Dict_LockInternalState(False)
