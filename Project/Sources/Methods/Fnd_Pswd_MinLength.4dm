//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_MinLength ({min chars to use{; min limitation}}) --> Number

// Allows the developer to set the Minimum password length, and
//   optionally the Minimum password length defined in the Generator
//   dialog. Returns the current value of the Minimum password length.

// Access: Shared

// Parameters: 
//   $inMinChars_i : Longint : The Minimum password length setting (optional)
//   $inMinLimitation_i : Longint : The Minimum value displayed in the pop-up menu (optional)

// Returns: 
//   $pswdMinLength_i : Longint : The currently set Minimum length

// Created by Dave Batton on Mar 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inMinChars_i : Integer; $inMinLimitation_i : Integer)->$pswdMinLength_i : Integer

Fnd_Pswd_Init

If (Count parameters>=1)
	
	Use (Storage.Fnd.Pswd)
		Storage.Fnd.Pswd.minLength:=$inMinChars_i
		
		If (Count parameters>=2)
			Storage.Fnd.Pswd.minLengthLimit:=$inMinLimitation_i
		End if 
		
		If (Storage.Fnd.Pswd.minLength<Storage.Fnd.Pswd.minLengthLimit)
			Storage.Fnd.Pswd.minLength:=Storage.Fnd.Pswd.minLengthLimit
		End if 
		
		// The generator draws its length from the span between the two, so an
		//   inverted pair used to mean the maximum was not merely ignored but
		//   set how far above the minimum the length could run. The dialog has
		//   always pushed the maximum up here; now the API does too.
		If (Storage.Fnd.Pswd.minLength>Storage.Fnd.Pswd.maxLength)
			Storage.Fnd.Pswd.maxLength:=Storage.Fnd.Pswd.minLength
		End if 
		
	End use 
	
End if 

$pswdMinLength_i:=Num(Storage.Fnd.Pswd.minLength)
