//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_ExcludeCharacters ({characters}) --> Text

// Pass any characters that should be excluded from generate passwords.
// Returns the currently specified excluded characters.

// Access: Shared

// Parameters: 
//   $inCharacters_t : Text : Characters to exclude (optional)

// Returns: 
//   $pswdExcludeCharacters_t : Text : The current list of excluded characters

// Created by Dave Batton on Mar 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inCharacters_t : Text)->$pswdExcludeCharacters_t : Text

Fnd_Pswd_Init

If (Count parameters>=1)
	
	Use (Storage.Fnd.Pswd)
		Storage.Fnd.Pswd.excludedCharacters:=$inCharacters_t
		Storage.Fnd.Pswd.useExcluded:=($inCharacters_t#"")
	End use 
	
End if 

// As in Fnd_Pswd_CustomCharacters, the clearing used to happen on a read too.
$pswdExcludeCharacters_t:=(Bool(Storage.Fnd.Pswd.useExcluded)) ? String(Storage.Fnd.Pswd.excludedCharacters) : ""
