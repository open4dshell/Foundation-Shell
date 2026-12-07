//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_UseNumbers ({use numbers?}) --> Boolean

// Pass True to tell the password generator to use numbers in passwords.
// Returns the current setting.

// Access: Shared

// Parameters: 
//   $inNumbers_b : Boolean : True to use numbers (optional)

// Returns: 
//   $usesNumbers_b : Boolean : True if numbers can be used

// Created by Dave Batton on Mar 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inNumbers_b : Boolean)->$usesNumbers_b : Boolean

Fnd_Pswd_Init

If (Count parameters>=1)
	
	Use (Storage.Fnd.Pswd)
		Storage.Fnd.Pswd.useNumbers:=$inNumbers_b
	End use 
	
End if 

$usesNumbers_b:=Bool(Storage.Fnd.Pswd.useNumbers)
