//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_UseLowercase ({use Lowercase?}) --> Boolean

// Pass True to tell the password generator to use lowercase letters in passwords.
// Returns the current setting.

// Access: Shared

// Parameters: 
//   $inLowercase_b : Boolean : True to use lowercase letters (optional)

// Returns: 
//   $usesLowercase_b : Boolean : True if lowercase letters can be used

// Created by Dave Batton on Mar 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inLowercase_b : Boolean)->$usesLowercase_b : Boolean

Fnd_Pswd_Init

If (Count parameters>=1)
	
	Use (Storage.Fnd.Pswd)
		Storage.Fnd.Pswd.useLowercase:=$inLowercase_b
	End use 
	
End if 

$usesLowercase_b:=Bool(Storage.Fnd.Pswd.useLowercase)
