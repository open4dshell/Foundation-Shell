//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_Load (->blob or path)

// Loads a dictionary from either a blob or a file

// Access: Private

// Parameters: 
//   $source_ptr : Pointer : Dictionary or path

// Returns: 
//   $dictionary_i : Longint : Dictionary ID

// Created by Rob Laveaux
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($source_ptr : Pointer)->$dictionary_i : Integer

var $index_i; $count_i; $type_i : Integer
var $rootNode_t; $itemNode_t; $key_tNode_t; $type_iNode_t; $value_tNode_t : Text
var $tagName_t; $version_t; $name_t; $key_t; $value_t : Text


// Parse the XML data
Case of 
	: (Type($source_ptr->)=Is BLOB)
		$rootNode_t:=DOM Parse XML variable($source_ptr->; False)
	: (Type($source_ptr->)=Is text)
		$rootNode_t:=DOM Parse XML source($source_ptr->; False)
	Else 
		OK:=0
End case 

// If parsed successfully
If (OK=1)
	
	// Get some info from the root element
	DOM GET XML ELEMENT NAME($rootNode_t; $tagName_t)
	DOM GET XML ATTRIBUTE BY NAME($rootNode_t; "version"; $version_t)
	DOM GET XML ATTRIBUTE BY NAME($rootNode_t; "name"; $name_t)
	
	// Check the tag name of the root element and the version to see if it looks valid
	If (($tagName_t="dictionary") & ($version_t="1.0"))
		
		// Everything looks valid, so let's create the dictionary
		$dictionary_i:=Fnd_Dict_New($name_t)
		
		// Get the number of item nodes
		$count_i:=DOM Count XML elements($rootNode_t; "item")
		
		For ($index_i; 1; $count_i)
			
			// Get the key, type and value
			$itemNode_t:=DOM Get XML element($rootNode_t; "item"; $index_i)
			$key_tNode_t:=DOM Get XML element($itemNode_t; "key"; 1; $key_t)
			$type_iNode_t:=DOM Get XML element($itemNode_t; "type"; 1; $type_i)
			$value_tNode_t:=DOM Get XML element($itemNode_t; "value"; 1; $value_t)
			
			// If we have a key and value, add it to the dictionary
			If (($key_t#"") & ($value_t#""))
				Fnd_Dict_SetValue($dictionary_i; $key_t; $value_t; $type_i)
			End if 
			
		End for 
		
	End if 
	
	DOM CLOSE XML($rootNode_t)
	
End if 
