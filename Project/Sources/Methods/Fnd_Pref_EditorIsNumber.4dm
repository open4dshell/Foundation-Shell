//%attributes = {"invisible":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_EditorIsNumber (text) --> Boolean

// Whether the text is a number, for the editor to check an edit before it is
//   written.

// Num cannot answer this on its own: it returns 0 for text that is not a number
//   at all, which is indistinguishable from a genuine zero. So the characters
//   are looked at instead - an optional sign, digits, and at most one decimal
//   separator.

// The separator is taken from the machine, so a comma is a decimal point where
//   that is the local convention. Leading and trailing spaces are ignored.

// Access: Private

// Parameters:
//   $text_t : Text : The text to weigh

// Returns:
//   $isNumber_b : Boolean : True when it converts

// Created by Wayne Stewart (Claude) on 2026-08-15
// ----------------------------------------------------

#DECLARE($text_t : Text)->$isNumber_b : Boolean

var $trimmed_t; $character_t; $separator_t : Text
var $position_i; $digits_i; $separators_i : Integer

$trimmed_t:=Fnd_Text_StripSpaces($text_t)

$separator_t:=String(1.5)[[2]]  // "." or "," as this machine writes it

$digits_i:=0
$separators_i:=0
$isNumber_b:=True

If ($trimmed_t="")
	$isNumber_b:=False

Else

	For ($position_i; 1; Length($trimmed_t))

		$character_t:=$trimmed_t[[$position_i]]

		Case of

				// A sign is only a sign in front.
			: (($character_t="-") || ($character_t="+"))

				If ($position_i#1)
					$isNumber_b:=False

				End if

			: ($character_t=$separator_t)
				$separators_i:=$separators_i+1

			: (($character_t>="0") && ($character_t<="9"))
				$digits_i:=$digits_i+1

			Else
				$isNumber_b:=False

		End case

	End for

	If (($digits_i=0) || ($separators_i>1))
		$isNumber_b:=False

	End if

End if
