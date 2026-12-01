//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_New ({name}) --> Longint

// Creates a new dictionary and returns a refernece to it.

// Access: Shared

// Parameters: 
//   $inName_t : Text : Name (optional)

// Returns: 
//   $dictionary_i : Longint : Dictionary ID

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inName_t : Text)->$dictionary_i : Integer

var $name_t : Text
var $count_i : Integer

If (Count parameters>=1)
	$name_t:=$inName_t
End if 

Fnd_Dict_LockInternalState(True)

// Check if there is an unused dictionary left
$dictionary_i:=Find in array(<>Fnd_Dict_RetainCounts_ai; 0)

// If all dictionaries are in use, create a new one
If ($dictionary_i=-1)
	$dictionary_i:=Size of array(<>Fnd_Dict_Names_at)+1
	INSERT IN ARRAY(<>Fnd_Dict_Names_at; $dictionary_i)
	INSERT IN ARRAY(<>Fnd_Dict_RetainCounts_ai; $dictionary_i)
	INSERT IN ARRAY(<>Fnd_Dict_Keys_at; $dictionary_i)
	INSERT IN ARRAY(<>Fnd_Dict_Values_at; $dictionary_i)
	INSERT IN ARRAY(<>Fnd_Dict_DataTypes_ai; $dictionary_i)
End if 

// Make sure we have a name
If ($name_t="")
	$name_t:="Dictionary "+String($dictionary_i)
End if 

// Store the name of the dictionary
<>Fnd_Dict_Names_at{$dictionary_i}:=$name_t

// Set the retain count to 1
<>Fnd_Dict_RetainCounts_ai{$dictionary_i}:=1

// Make sure the dictionary is empty (because of a side effect of INSERT ELEMENT)
$count_i:=Size of array(<>Fnd_Dict_Keys_at{$dictionary_i})
If ($count_i>0)
	DELETE FROM ARRAY(<>Fnd_Dict_Keys_at{$dictionary_i}; 1; $count_i)
End if 
$count_i:=Size of array(<>Fnd_Dict_Values_at{$dictionary_i})
If ($count_i>0)
	DELETE FROM ARRAY(<>Fnd_Dict_Values_at{$dictionary_i}; 1; $count_i)
End if 
$count_i:=Size of array(<>Fnd_Dict_DataTypes_ai{$dictionary_i})
If ($count_i>0)
	DELETE FROM ARRAY(<>Fnd_Dict_DataTypes_ai{$dictionary_i}; 1; $count_i)
End if 

Fnd_Dict_LockInternalState(False)

