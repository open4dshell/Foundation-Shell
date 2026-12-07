//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_ClassCharacters ($settings_o : Object) --> $classes_c : Collection

// The character classes a generation may draw from, one string per class, with
//   the excluded characters already taken out. A class left with nothing after
//   the exclusions is dropped rather than returned empty.

// Fnd_Pswd_GetValidCharacters joins these; Fnd_Pswd_GeneratePassword keeps them
//   apart so it can take one character from each.

// Access: Private

// Parameters:
//   $settings_o : Object : Settings, as returned by Fnd_Pswd_Settings

// Returns:
//   $classes_c : Collection : Strings of characters, one per class in use

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

#DECLARE($settings_o : Object)->$classes_c : Collection

var $candidates_c : Collection
var $characters_t; $kept_t; $excluded_t; $character_t : Text
var $position_i : Integer

$candidates_c:=New collection

If (Bool($settings_o.useUppercase))
	$candidates_c.push("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
End if

If (Bool($settings_o.useLowercase))
	$candidates_c.push("abcdefghijklmnopqrstuvwxyz")
End if

If (Bool($settings_o.useNumbers))
	$candidates_c.push("0123456789")
End if

If (Bool($settings_o.useSymbols))
	$candidates_c.push("!@#$%^&*()-+=/\\[]{}?")
End if

If (Bool($settings_o.useCustom))
	$candidates_c.push(String($settings_o.customCharacters))
End if

$excluded_t:=(Bool($settings_o.useExcluded)) ? String($settings_o.excludedCharacters) : ""

$classes_c:=New collection

For each ($characters_t; $candidates_c)

	$kept_t:=""

	// Kept character by character rather than by Replace string, which matches
	//   case insensitively unless passed *: excluding "l" used to take "L" as
	//   well, so the shipped list of five characters removed eight. Position
	//   with * is exact, and a caller now loses only what it named.
	For ($position_i; 1; Length($characters_t))
		$character_t:=$characters_t[[$position_i]]

		If (Position($character_t; $excluded_t; *)=0)
			$kept_t:=$kept_t+$character_t
		End if

	End for

	If ($kept_t#"")
		$classes_c.push($kept_t)
	End if

End for each
