//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_CustomCharacters ({characters}) --> Text

// Pass any custom characters that should be used to generate passwords.
// Returns the currently specified custom characters.

// Access: Shared

// Parameters: 
//   $inCharacters_t : Text : Custom characters to use (optional)

// Returns: 
//   $pswdCustomCharacters_t : Text : The current custom characters

// Created by Dave Batton on Mar 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inCharacters_t : Text)->$pswdCustomCharacters_t : Text

Fnd_Pswd_Init

If (Count parameters>=1)
	
	Use (Storage.Fnd.Pswd)
		Storage.Fnd.Pswd.customCharacters:=$inCharacters_t
		Storage.Fnd.Pswd.useCustom:=($inCharacters_t#"")
	End use 
	
End if 

// The clearing used to sit outside this test, so reading the setting wrote to
//   it. Nothing depended on that, and a getter that writes cannot be called
//   from a preemptive process.
$pswdCustomCharacters_t:=(Bool(Storage.Fnd.Pswd.useCustom)) ? String(Storage.Fnd.Pswd.customCharacters) : ""
