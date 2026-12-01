//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_ID (name) --> Number

// Returns the reference number of the dictionary with the specified name.
// Returns 0 if the dictionary does not exist.

// Access: Shared

// Parameters: 
//   $name_t : Text : A dictionary name

// Returns: 
//   $dictionary_i : Longint : The dictionary's reference number

// Created by Dave Batton on Sep 23, 2007
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($name_t : Text)->$dictionary_i : Integer

var $element_i : Integer


$dictionary_i:=0

Fnd_Dict_LockInternalState(True)

$element_i:=Find in array(<>Fnd_Dict_Names_at; $name_t)
If ($element_i>0)
	$dictionary_i:=$element_i
End if 

Fnd_Dict_LockInternalState(False)

