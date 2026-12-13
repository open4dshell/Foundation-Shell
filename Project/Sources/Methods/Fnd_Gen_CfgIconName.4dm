//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconName (base) --> Text

// Turns a picture's name into the name its toolbar files are given: each word starts with a capital,
//   the rest of the word is left as it is, and the separators go. A word is a run of letters and
//   digits, so a space, an underscore, a hyphen, a full stop, a bracket or any other mark ends one:
//   "Add v2" is "AddV2", "lock (open)" is "LockOpen", "user-group" is "UserGroup". A name with no
//   letter or digit in it is "Icon".

// Access: Private

// Parameters:
//   $base_t : Text : The picture's name, without its extension

// Returns:
//   $name_t : Text : The name

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($base_t : Text)->$name_t : Text

var $i; $code_i : Integer
var $char_t : Text
var $word_b; $startsWord_b : Boolean

$name_t:=""
$startsWord_b:=True

For ($i; 1; Length($base_t))
	$char_t:=Substring($base_t; $i; 1)
	$code_i:=Character code($char_t)
	
	// Digits, ASCII letters, and the accented letters of Latin-1 and Latin Extended
	$word_b:=((($code_i>=48) && ($code_i<=57)) || (($code_i>=65) && ($code_i<=90)) || (($code_i>=97) && ($code_i<=122)) || (($code_i>=192) && ($code_i<=591) && ($code_i#215) && ($code_i#247)))
	
	If ($word_b)
		If ($startsWord_b)
			$name_t:=($name_t+Uppercase($char_t))
		Else 
			$name_t:=($name_t+$char_t)
		End if 
		$startsWord_b:=False
	Else 
		$startsWord_b:=True
	End if 
End for 

If ($name_t="")
	$name_t:="Icon"
End if 
