//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_DataType (dict ID; key name) --> Number

// Returns the data type of a key.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name

// Returns: 
//   $type_i : Longint : Data type

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text)->$type_i : Integer

var $index_i : Integer


Fnd_Dict_LockInternalState(True)

$type_i:=Is undefined

If (Fnd_Dict_IsValid($dictionary_i))
	
	// Lookup the key and get its associated value
	$index_i:=Find in array(<>Fnd_Dict_Keys_at{$dictionary_i}; $key_t)
	If ($index_i#-1)
		$type_i:=<>Fnd_Dict_DataTypes_ai{$dictionary_i}{$index_i}
	End if 
	
End if 

Fnd_Dict_LockInternalState(False)
