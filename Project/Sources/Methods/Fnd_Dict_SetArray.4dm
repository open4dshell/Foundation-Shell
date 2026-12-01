//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_SetArray (dict ID; key; ->array)

// Stores an array of values inside a dictionary.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key
//   $value_ptr : Pointer : Array

// Returns: Nothing

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text; $value_ptr : Pointer)

var $type_i; $index_i; $count_i : Integer
var $suffix_t : Text


Fnd_Dict_LockInternalState(True)

If (Fnd_Dict_IsValid($dictionary_i))
	
	$type_i:=Type($value_ptr->)
	$count_i:=Size of array($value_ptr->)
	
	// Remove all previous entries related to the array
	Fnd_Dict_Remove($dictionary_i; $key_t+".@")
	
	// Store the array value itself
	Fnd_Dict_SetLongint($dictionary_i; $key_t+".selected"; $value_ptr->)
	Fnd_Dict_SetLongint($dictionary_i; $key_t+".count"; Size of array($value_ptr->))
	
	// Store the items in the array
	For ($index_i; 1; $count_i)
		$suffix_t:="."+String($index_i)
		Case of 
			: (($type_i=Text array) | ($type_i=String array))
				Fnd_Dict_SetText($dictionary_i; $key_t+$suffix_t; $value_ptr->{$index_i})
			: (($type_i=LongInt array) | ($type_i=Integer array))
				Fnd_Dict_SetLongint($dictionary_i; $key_t+$suffix_t; $value_ptr->{$index_i})
			: ($type_i=Real array)
				Fnd_Dict_SetReal($dictionary_i; $key_t+$suffix_t; $value_ptr->{$index_i})
			: ($type_i=Boolean array)
				Fnd_Dict_SetBoolean($dictionary_i; $key_t+$suffix_t; $value_ptr->{$index_i})
			: ($type_i=Date array)
				Fnd_Dict_SetDate($dictionary_i; $key_t+$suffix_t; $value_ptr->{$index_i})
			: ($type_i=Pointer array)
				Fnd_Dict_SetPointer($dictionary_i; $key_t+$suffix_t; $value_ptr->{$index_i})
		End case 
	End for 
	
End if 

Fnd_Dict_LockInternalState(False)
