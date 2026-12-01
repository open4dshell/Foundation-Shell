//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValLocals ($code_t : Text) --> Collection

// Returns the local variable names ($name) written in some code, in order and as written,
//   each once (names are compared without regard to case). Text inside strings is skipped, and
//   numbered parameters ($1, ${2}) are not locals. Pass the code without its comments.

// Access: Private

// Parameters:
//   $code_t : Text : The code, without comments

// Returns:
//   $names_c : Collection : The local variable names, each with its $

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($code_t : Text)->$names_c : Collection

var $name_t : Text
var $i; $code_i : Integer
var $inString_b; $isNameChar_b : Boolean
var $lowered_c : Collection

$names_c:=New collection
$lowered_c:=New collection
$i:=1

While ($i<=Length($code_t))
	$code_i:=Character code($code_t[[$i]])

	Case of
		: ($code_i=34)  // "
			$inString_b:=Not($inString_b)
			$i:=$i+1

		: ((($code_i=13) || ($code_i=10)))  // A string never runs past its line
			$inString_b:=False
			$i:=$i+1

		: ((Not($inString_b)) && ($code_i=36))  // $
			$name_t:="$"
			$i:=$i+1
			$isNameChar_b:=True

			While ($isNameChar_b && ($i<=Length($code_t)))
				$code_i:=Character code($code_t[[$i]])
				$isNameChar_b:=(($code_i>=48) && ($code_i<=57)) || (($code_i>=65) && ($code_i<=90)) || (($code_i>=97) && ($code_i<=122)) || ($code_i=95) || ($code_i>127)
				If ($isNameChar_b)
					$name_t:=$name_t+$code_t[[$i]]
					$i:=$i+1
				End if
			End while

			// $1 is a parameter; a lone $ is not a name
			If ((Length($name_t)>1) && (Not((Character code($name_t[[2]])>=48) && (Character code($name_t[[2]])<=57))))
				If ($lowered_c.indexOf(Lowercase($name_t; *))<0)
					$lowered_c.push(Lowercase($name_t; *))
					$names_c.push($name_t)
				End if
			End if

		: (($code_i=92) && $inString_b)  // \ escapes the next character in a string
			$i:=$i+2

		Else
			$i:=$i+1
	End case
End while
