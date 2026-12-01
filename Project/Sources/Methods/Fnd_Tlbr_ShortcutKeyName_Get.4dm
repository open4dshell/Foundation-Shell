//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_ShortcutKeyName_Get (Character) --> Text

// Because it's not easy putting the actual keycode
// into the buttons on the toolbar Master form for trapping shortcuts,
// we have names for some of them, and this 
// routine converts the single character keycode into that name.

// Access: Private

// Parameters: 
//   $keyCodeChar_t : Text : The Key Code character

// Returns: 
//   $keyCodeName_t : Text : The Key Code Alias Name

//Author: Mark Mitchenall
//Created: 16/4/02 at 2:20 AM
//Toolbar Component - © mitchenall.com 2002
// WBS 03 December 2024: Swap to var syntax for declarations
// ----------------------------------------------------

#DECLARE($keyCodeChar_t : Text)->$keyCodeName_t : Text

ARRAY TEXT($keyCodeNames; 127)
$keyCodeNames{3}:="Enter"
$keyCodeNames{127}:="Del"
$keyCodeNames{28}:="Left"
$keyCodeNames{29}:="Right"
$keyCodeNames{30}:="Up"
$keyCodeNames{31}:="Down"
$keyCodeNames{8}:="Backspace"
$keyCodeNames{27}:="Esc"
$keyCodeNames{Character code(".")}:="Period"

If ((Character code($keyCodeChar_t[[1]])>0) & (Character code($keyCodeChar_t[[1]])<128))
	If ($keyCodeNames{Character code($keyCodeChar_t[[1]])}#"")
		$keyCodeName_t:=$keyCodeNames{Character code($keyCodeChar_t[[1]])}
	Else 
		$keyCodeName_t:=$keyCodeChar_t
	End if 
Else 
	$keyCodeName_t:=$keyCodeChar_t
End if 
