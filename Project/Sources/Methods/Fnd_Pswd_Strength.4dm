//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_Strength ($password_t : Text {; $options_v : Variant}) --> Object

// How much work guessing the password would be, given only its length and the
//   character classes it draws on.

// ```
//   $strength_o:=Fnd_Pswd_Strength("Tr0ub4dor&3")
//   $strength_o.bits    -->  72.1
//   $strength_o.rating  -->  3
// ```

// rating runs 0 to 4 — very weak, weak, reasonable, strong, very strong — at
// the customary boundaries of 28, 36, 60 and 128 bits. Pass rating through
// Fnd_Gen_GetString("Fnd_Pswd"; "Strength"+String(rating)) for a localized name.

// By default this counts the pool a guesser would have to search, which is an
// upper bound rather than a judgement: it cannot know a password is a
// dictionary word, and it badly overstates a pronounceable one, whose syllables
// are far more constrained than its letters suggest.

// So tell it what it is looking at when you know:
// ```
//   Fnd_Pswd_Strength($password_t; {type: Fnd_Pswd_TypePronounceable})
// ```
// which counts the passwords that shape can actually produce instead — about
// 79 bits for the three-group default, against the 131 its characters imply.

// Access: Shared

// Parameters:
//   $password_t : Text : The password to weigh
//   $options_v : Variant : { type } — how it was generated, if known (optional)

// Returns:
//   $strength_o : Object : { length ; poolSize ; bits ; rating }

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

#DECLARE($password_t : Text; $options_v : Variant)->$strength_o : Object

var $character_t : Text
var $position_i; $poolSize_i; $groups_i; $letters_i : Integer
var $hasLower_b; $hasUpper_b; $hasDigit_b; $hasSymbol_b : Boolean

$strength_o:=New object("length"; Length($password_t); "poolSize"; 0; "bits"; 0; "rating"; 0)

If ($password_t="")
	return
End if

// The syllable form is rigid, so the number of passwords it can produce can be
//   counted directly: 20 consonants, 6 vowels and 20 consonants a syllable, two
//   syllables a group, then a digit dropped on one of the letter positions and
//   a capital on one of the rest.
If ((Count parameters>=2) && (Value type($options_v)=Is object) && ($options_v.type=Fnd_Pswd_TypePronounceable))

	$groups_i:=Split string($password_t; "-").length
	$letters_i:=$groups_i*6

	$strength_o.poolSize:=0  // Not a pooled draw, so there is no pool to report.
	$strength_o.bits:=Round(((2*$groups_i)*(Log(20*6*20)/Log(2)))+(Log($letters_i)/Log(2))+(Log(10)/Log(2))+(Log($letters_i-1)/Log(2)); 1)

	Case of
		: ($strength_o.bits<28)
			$strength_o.rating:=0

		: ($strength_o.bits<36)
			$strength_o.rating:=1

		: ($strength_o.bits<60)
			$strength_o.rating:=2

		: ($strength_o.bits<128)
			$strength_o.rating:=3

		Else
			$strength_o.rating:=4

	End case

	return

End if

For ($position_i; 1; Length($password_t))

	$character_t:=$password_t[[$position_i]]

	Case of
		: (Position($character_t; "abcdefghijklmnopqrstuvwxyz"; *)>0)
			$hasLower_b:=True

		: (Position($character_t; "ABCDEFGHIJKLMNOPQRSTUVWXYZ"; *)>0)
			$hasUpper_b:=True

		: (Position($character_t; "0123456789"; *)>0)
			$hasDigit_b:=True

		Else
			$hasSymbol_b:=True

	End case

End for

$poolSize_i:=0
$poolSize_i:=$poolSize_i+(($hasLower_b) ? 26 : 0)
$poolSize_i:=$poolSize_i+(($hasUpper_b) ? 26 : 0)
$poolSize_i:=$poolSize_i+(($hasDigit_b) ? 10 : 0)

// Every printable character that is not a letter or a digit, which is the pool
//   a guesser would have to allow for once one of them appears.
$poolSize_i:=$poolSize_i+(($hasSymbol_b) ? 33 : 0)

$strength_o.poolSize:=$poolSize_i

// Log is natural, so the change of base is what turns the pool into bits.
$strength_o.bits:=Round(Length($password_t)*(Log($poolSize_i)/Log(2)); 1)

Case of
	: ($strength_o.bits<28)
		$strength_o.rating:=0

	: ($strength_o.bits<36)
		$strength_o.rating:=1

	: ($strength_o.bits<60)
		$strength_o.rating:=2

	: ($strength_o.bits<128)
		$strength_o.rating:=3

	Else
		$strength_o.rating:=4

End case
