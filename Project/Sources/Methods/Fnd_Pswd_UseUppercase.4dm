//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_UseUppercase ({use uppercase?}) --> Boolean

// Pass True to tell the password generator to use uppercase letters in passwords.
// Returns the current setting.

// Access: Shared

// Parameters: 
//   $inUppercase_b : Boolean : True to use uppercase letters (optional)

// Returns: 
//   $usesUppercase_b : Boolean : True if uppercase letters can be used

// Created by Dave Batton on Mar 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inUppercase_b : Boolean)->$usesUppercase_b : Boolean

Fnd_Pswd_Init

If (Count parameters>=1)
	
	Use (Storage.Fnd.Pswd)
		Storage.Fnd.Pswd.useUppercase:=$inUppercase_b
	End use 
	
End if 

$usesUppercase_b:=Bool(Storage.Fnd.Pswd.useUppercase)
