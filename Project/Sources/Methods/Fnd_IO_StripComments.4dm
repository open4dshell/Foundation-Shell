//%attributes = {"invisible":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_StripComments ($code_t : Text) --> Text

// Returns 4D code with its // and /* */ comments removed. Strings are kept, and a // inside a
//   string does not start a comment. Every line end is kept, those inside a /* */ comment
//   included, so line n of the result is line n of the code.

// Access: Private

// Parameters:
//   $code_t : Text : The code

// Returns:
//   $stripped_t : Text : The code without comments

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($code_t : Text)->$stripped_t : Text

var $kept_c : Collection
var $i; $length_i; $state_i; $char_i; $next_i : Integer

// States: 0 code, 1 inside a string, 2 inside a // comment, 3 inside a /* */ comment.
//   Strings are followed so that a // inside one, as in a URL, does not start a comment.
$kept_c:=New collection
$length_i:=Length($code_t)
$state_i:=0
$i:=1

While ($i<=$length_i)
	$char_i:=Character code($code_t[[$i]])

	If ($i<$length_i)
		$next_i:=Character code($code_t[[$i+1]])
	Else
		$next_i:=0
	End if

	Case of
		: ($state_i=0)
			Case of
				: (($char_i=47) && ($next_i=47))  // //
					$state_i:=2
					$i:=$i+1

				: (($char_i=47) && ($next_i=42))  // /*
					$state_i:=3
					$i:=$i+1

				Else
					If ($char_i=34)  // "
						$state_i:=1
					End if
					$kept_c.push($code_t[[$i]])
			End case

		: ($state_i=1)
			$kept_c.push($code_t[[$i]])

			Case of
				: (($char_i=92) && ($i<$length_i))  // \ escapes the next character
					$kept_c.push($code_t[[$i+1]])
					$i:=$i+1

				: (($char_i=34) || ($char_i=13) || ($char_i=10))  // A string never runs past its line
					$state_i:=0
			End case

		: ($state_i=2)
			If (($char_i=13) || ($char_i=10))
				$state_i:=0
				$kept_c.push($code_t[[$i]])
			End if

		Else   // 3
			Case of
				: (($char_i=42) && ($next_i=47))  // */
					$state_i:=0
					$kept_c.push(" ")
					$i:=$i+1

				: (($char_i=13) || ($char_i=10))  // Line ends are kept, so that line numbers still match
					$kept_c.push($code_t[[$i]])
			End case
	End case

	$i:=$i+1
End while

$stripped_t:=$kept_c.join("")
