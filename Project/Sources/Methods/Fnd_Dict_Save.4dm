//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_Save (dict ID; ->blob or path)

// Saves a dictionary as either a blob or a file.

// Access: Private

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $blobPath_ptr : Pointer : Blob or path

// Returns: Nothing

// Created by Rob Laveaux
// Modified by Dave Batton on Sep 24, 2007
//   Wrapped the XML commands in EXECUTE statements so the method can be compiled
//   with 4D 2003. Also added an error message in case it gets run in 4D 2003.
// Modified by Dave Batton on Jan 8, 2008
//   Changed all of the hard-coded 4D commands in EXECUTE statements to use "Command name" instead.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $blobPath_ptr : Pointer)

var $index_i : Integer
var $value_t; $root_t; $item_t; $element_t : Text

Fnd_Dict_LockInternalState(True)

If (Fnd_Dict_IsValid($dictionary_i))
	
	// Create the XML document
	$root_t:=DOM Create XML Ref("dictionary")
	
	// Set the version and name attributes for the root node
	DOM SET XML ATTRIBUTE($root_t; "version"; "1.0")
	DOM SET XML ATTRIBUTE($root_t; "name"; <>Fnd_Dict_Names_at{$dictionary_i})
	
	// Loop through the items in the dictionary
	For ($index_i; 1; Size of array(<>Fnd_Dict_Keys_at{$dictionary_i}))
		
		// Create the item, key, type and value elements
		$item_t:=DOM Create XML element($root_t; "item")
		
		$element_t:=DOM Create XML element($item_t; "key")
		$value_t:=<>Fnd_Dict_Keys_at{$dictionary_i}{$index_i}
		DOM SET XML ELEMENT VALUE($element_t; $value_t)
		
		$element_t:=DOM Create XML element($item_t; "type")
		$value_t:=String(<>Fnd_Dict_DataTypes_ai{$dictionary_i}{$index_i})
		DOM SET XML ELEMENT VALUE($element_t; $value_t)
		
		$element_t:=DOM Create XML element($item_t; "value")
		$value_t:=<>Fnd_Dict_Values_at{$dictionary_i}{$index_i}
		DOM SET XML ELEMENT VALUE($element_t; $value_t)
		
	End for 
	
	// Save the XML data to a blob or to a file
	Case of 
		: (Type($blobPath_ptr->)=Is BLOB)
			DOM EXPORT TO VAR($root_t; $blobPath_ptr->)
		: (Type($blobPath_ptr->)=Is text)
			DOM EXPORT TO FILE($root_t; $blobPath_ptr->)
	End case 
	
	DOM CLOSE XML($root_t)
	
End if 

Fnd_Dict_LockInternalState(False)
