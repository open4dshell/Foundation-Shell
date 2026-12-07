//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_GetValidCharacters ({options}) --> Text

// Returns a string with all of the allowed password characters
//   (based on the user's preference settings).

// Pass an object to answer for settings other than the stored ones, without
// changing them:
// ```
//   Fnd_Pswd_GetValidCharacters({useSymbols: False; excludedCharacters: "0O"})
// ```

// Access: Shared

// Parameters:
//   $options_v : Variant : Settings to override for this call (optional)

// Returns:
//   $validChars_t : Text : A string of all valid characters

// Created by Dave Batton on Mar 16, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($options_v : Variant)->$validChars_t : Text

var $settings_o : Object

If (Count parameters>=1)
	$settings_o:=Fnd_Pswd_Settings($options_v)
	
Else 
	$settings_o:=Fnd_Pswd_Settings
	
End if 

$validChars_t:=Fnd_Pswd_ClassCharacters($settings_o).join("")
