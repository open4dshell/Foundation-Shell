//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_Pronounceable ($settings_o : Object) --> $password_t : Text

// A password of pronounceable syllables, in the shape macOS offers when it
//   fills a password field: groups of six lowercase letters joined by hyphens,
//   with exactly one character replaced by a digit and one letter capitalised.

//   cydpin-rupxA0-cuhvux        kajdy6-Qiptot-qabwot

// Each group is two consonant-vowel-consonant syllables. No word list is
// involved, which is the difference between this and a passphrase generator.

// The group count comes from maxLength rather than from a setting of its own: a
// group is seven characters with its hyphen, so the most that fit are used, and
// never fewer than two. The default range of 12 to 24 gives three groups and
// twenty characters, which is the macOS shape.

// Access: Private

// Parameters:
//   $settings_o : Object : Settings, as returned by Fnd_Pswd_Settings

// Returns:
//   $password_t : Text : The generated password

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

#DECLARE($settings_o : Object)->$password_t : Text

var $consonants_t; $vowels_t; $digits_t; $group_t : Text
var $groups_c; $letterPositions_c : Collection
var $groupCount_i; $group_i; $syllable_i; $position_i; $digitAt_i; $capitalAt_i : Integer

$consonants_t:="bcdfghjklmnpqrstvwxz"
$vowels_t:="aeiouy"
$digits_t:="0123456789"

// Seven characters a group once its hyphen is counted, and the trailing hyphen
//   that is not there gives the +1.
$groupCount_i:=Int((Num($settings_o.maxLength)+1)/7)

If ($groupCount_i<2)
	$groupCount_i:=2
End if

$groups_c:=New collection

For ($group_i; 1; $groupCount_i)

	$group_t:=""

	For ($syllable_i; 1; 2)
		$group_t:=$group_t+$consonants_t[[Fnd_Pswd_RandomBelow(Length($consonants_t))+1]]
		$group_t:=$group_t+$vowels_t[[Fnd_Pswd_RandomBelow(Length($vowels_t))+1]]
		$group_t:=$group_t+$consonants_t[[Fnd_Pswd_RandomBelow(Length($consonants_t))+1]]
	End for

	$groups_c.push($group_t)

End for

$password_t:=$groups_c.join("-")

// The hyphens are fixed, so the two substitutions below choose among the letter
//   positions only and never land on one.
$letterPositions_c:=New collection

For ($position_i; 1; Length($password_t))

	If ($password_t[[$position_i]]#"-")
		$letterPositions_c.push($position_i)
	End if

End for

$digitAt_i:=$letterPositions_c[Fnd_Pswd_RandomBelow($letterPositions_c.length)]
$password_t:=Substring($password_t; 1; $digitAt_i-1)+$digits_t[[Fnd_Pswd_RandomBelow(10)+1]]+Substring($password_t; $digitAt_i+1)

// A different position, or the capital would overwrite the digit and the
//   password would end up with neither guarantee met.
Repeat
	$capitalAt_i:=$letterPositions_c[Fnd_Pswd_RandomBelow($letterPositions_c.length)]
Until ($capitalAt_i#$digitAt_i)

$password_t:=Substring($password_t; 1; $capitalAt_i-1)+Uppercase($password_t[[$capitalAt_i]])+Substring($password_t; $capitalAt_i+1)
