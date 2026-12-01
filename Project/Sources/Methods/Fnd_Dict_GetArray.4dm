//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_GetArray (dict ID; key name; ->values)

// Returns an array of values from a dictionary given a key.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name
//   $value_ptr : Pointer : Text array to receive values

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
	
	// Clear the contents of the array
	$count_i:=Size of array($value_ptr->)
	If ($count_i>0)
		DELETE FROM ARRAY($value_ptr->; 1; $count_i)
	End if 
	
	// Resize the array to the required size
	$count_i:=Fnd_Dict_GetLongint($dictionary_i; $key_t+".count")
	If ($count_i>0)
		INSERT IN ARRAY($value_ptr->; 1; $count_i)
	End if 
	
	// Set the selected value
	$value_ptr->:=Fnd_Dict_GetLongint($dictionary_i; $key_t+".selected")
	
	// Read the items
	For ($index_i; 1; $count_i)
		
		$suffix_t:="."+String($index_i)
		
		Case of 
			: (($type_i=Text array) | ($type_i=String array))
				$value_ptr->{$index_i}:=Fnd_Dict_GetText($dictionary_i; $key_t+$suffix_t)
			: (($type_i=LongInt array) | ($type_i=Integer array))
				$value_ptr->{$index_i}:=Fnd_Dict_GetLongint($dictionary_i; $key_t+$suffix_t)
			: ($type_i=Real array)
				$value_ptr->{$index_i}:=Fnd_Dict_GetReal($dictionary_i; $key_t+$suffix_t)
			: ($type_i=Boolean array)
				$value_ptr->{$index_i}:=Fnd_Dict_GetBoolean($dictionary_i; $key_t+$suffix_t)
			: ($type_i=Date array)
				$value_ptr->{$index_i}:=Fnd_Dict_GetDate($dictionary_i; $key_t+$suffix_t)
			: ($type_i=Pointer array)
				$value_ptr->{$index_i}:=Fnd_Dict_GetPointer($dictionary_i; $key_t+$suffix_t)
		End case 
		
	End for 
	
End if 

Fnd_Dict_LockInternalState(False)
