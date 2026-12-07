//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_Capitalize (text{; style}) --> Text

// Modifies the capitalization of the text value. The options paramter
//   determines how the text will be modified. If no second parameter
//   is passed, Book Title capitalization is applied.

// Access: Shared

// Parameters: 
//   $theText_t : Text : The text to format
//   $options_i : Longint : Style (optional)
//      1 = Use Sentence Style capitalization (not yet implemented)
//      2 = Don't use exclude word list

// Returns: 
//   $theResult_t : Text : The formatted text

// Created by Dave Batton on Apr 26, 2004
// Modified by Ed Heckman, October 27, 2015
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($theText_t : Text; $options_i : Integer)->$theResult_t : Text

var $character_i : Integer
var $characters_t; $excludeWord_t : Text

$theResult_t:=$theText_t
If (Count parameters>=2)
Else 
	$options_i:=0
End if 

Fnd_Text_Init

If ($theResult_t#"")
	$characters_t:=".,;:/? -_+#"+Char(Double quote)  // Characters to uppercase next letter after.
	
	// Uppercase the first letter of each word.
	$theResult_t[[1]]:=Uppercase($theResult_t[[1]])
	For ($character_i; 1; Length($theResult_t)-1)
		If (Position($theResult_t[[$character_i]]; $characters_t)>0)
			$theResult_t[[$character_i+1]]:=Uppercase($theResult_t[[$character_i+1]])
		End if 
	End for 
	
	If (Not($options_i ?? 2))
		// Replace string is case insensitive, so replacing a word with the
		//   stored form of itself is what restores its lower case.
		For each ($excludeWord_t; Storage.Fnd.Text.capExcludeWords)
			$theResult_t:=Replace string($theResult_t; $excludeWord_t; $excludeWord_t)
		End for each 
	End if 
End if 

$theResult_t:=$theResult_t