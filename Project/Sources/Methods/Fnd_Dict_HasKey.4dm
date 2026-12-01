//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_HasKey (dict ID; key) --> Boolean

// Checks whether a dictionary contains a given key.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name

// Returns: 
//   $hasKey_b : Boolean : True if the key exists

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text)->$hasKey_b : Boolean

var $index_i : Integer


Fnd_Dict_LockInternalState(True)

If (Fnd_Dict_IsValid($dictionary_i))
	
	// Check if the key exists
	$index_i:=Find in array(<>Fnd_Dict_Keys_at{$dictionary_i}; $key_t)
	$hasKey_b:=($index_i#-1)
	
End if 

Fnd_Dict_LockInternalState(False)
