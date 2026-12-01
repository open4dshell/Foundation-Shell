//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_GetPointer (dict ID; key) --> Pointer

// Returns a pointer value from a dictionary given a key.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name

// Returns: 
//   $value_ptr : Pointer : The key's value

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text)->$value_ptr : Pointer

var $tableNum_i; $fieldNum_i; $position_i : Integer
var $variableName_t; $text_t : Text


$text_t:=Fnd_Dict_GetValue($dictionary_i; $key_t)

// Convert the text to a pointer
If ($text_t#"")
	
	// Split the stored values
	$position_i:=Position(";"; $text_t)
	$variableName_t:=Substring($text_t; 1; $position_i-1)
	$text_t:=Substring($text_t; $position_i+1)
	
	$position_i:=Position(";"; $text_t)
	$tableNum_i:=Num(Substring($text_t; 1; $position_i-1))
	$text_t:=Substring($text_t; $position_i+1)
	
	$fieldNum_i:=Num($text_t)
	
	// Construct a pointer from the various parts
	Case of 
		: (($variableName_t#"") & ($tableNum_i=0))
			$value_ptr:=Get pointer($variableName_t)
		: (($variableName_t#"") & ($tableNum_i>0))
			$value_ptr:=Get pointer($variableName_t+"{"+String($tableNum_i)+"}")  // Not sure if this works
		: (($tableNum_i>0) & ($fieldNum_i=0))
			$value_ptr:=Table($tableNum_i)
		: (($tableNum_i>0) & ($fieldNum_i>0))
			$value_ptr:=Field($tableNum_i; $fieldNum_i)
	End case 
	
End if 
