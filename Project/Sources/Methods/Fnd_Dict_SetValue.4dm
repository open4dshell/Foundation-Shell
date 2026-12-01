//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_SetValue (dict ID; key; value as text; data type)

// Assigns a value to a dictionary given a key

// Access: Private

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name
//   $value_t : Text : Value to store
//   $type_i : Longint : Data type

// Returns: Nothing

// Created by Rob Laveaux
// Modified by Dave Batton on Sep 23, 2007
//   Changed the APPEND TO ARRAY calls to 4D 2003 compatible code.
// Modified by Gary Boudreaux on Dec 22, 2008
//   Added description of $4 in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text; $value_t : Text; $type_i : Integer)

var $index_i : Integer


Fnd_Dict_LockInternalState(True)

If (Fnd_Dict_IsValid($dictionary_i))
	
	// Check if the key exists
	$index_i:=Find in array(<>Fnd_Dict_Keys_at{$dictionary_i}; $key_t)
	
	If ($index_i=-1)
		// Add the new key.
		$index_i:=Size of array(<>Fnd_Dict_Keys_at{$dictionary_i})+1
		INSERT IN ARRAY(<>Fnd_Dict_Keys_at{$dictionary_i}; $index_i)
		INSERT IN ARRAY(<>Fnd_Dict_Values_at{$dictionary_i}; $index_i)
		INSERT IN ARRAY(<>Fnd_Dict_DataTypes_ai{$dictionary_i}; $index_i)
	End if 
	
	<>Fnd_Dict_Keys_at{$dictionary_i}{$index_i}:=$key_t
	<>Fnd_Dict_Values_at{$dictionary_i}{$index_i}:=$value_t
	<>Fnd_Dict_DataTypes_ai{$dictionary_i}{$index_i}:=$type_i
	
End if 

Fnd_Dict_LockInternalState(False)
