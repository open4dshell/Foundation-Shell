//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_UseSymbols ({use symbols?}) --> Boolean

// Pass True to tell the password generator to use symbols in passwords.
// Returns the current setting.

// Access: Shared

// Parameters: 
//   $inSymbols_b : Boolean : True to use symbols (optional)

// Returns: 
//   $usesSymbols_b : Boolean : True if symbols can be used

// Created by Dave Batton on Mar 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inSymbols_b : Boolean)->$usesSymbols_b : Boolean

Fnd_Pswd_Init

If (Count parameters>=1)
	
	Use (Storage.Fnd.Pswd)
		Storage.Fnd.Pswd.useSymbols:=$inSymbols_b
	End use 
	
End if 

$usesSymbols_b:=Bool(Storage.Fnd.Pswd.useSymbols)
