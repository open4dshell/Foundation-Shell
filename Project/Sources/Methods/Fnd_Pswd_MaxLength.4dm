//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_MaxLength ({max chars to use{; max limitation}}) --> Number

// Allows the developer to set the maximum password length, and
//   optionally the maximum password length defined in the Generator
//   dialog. Returns the current value of the maximum password length.

// Access: Shared

// Parameters: 
//   $inMaxChars_i : Longint : The maximum password length setting (optional)
//   $inMaxLimitation_i : Longint : The maximum value displayed in the pop-up menu (optional)

// Returns: 
//   $pswdMaxLength_i : Longint : The currently set maximum length

// Created by Dave Batton on Mar 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inMaxChars_i : Integer; $inMaxLimitation_i : Integer)->$pswdMaxLength_i : Integer

Fnd_Pswd_Init

If (Count parameters>=1)
	
	Use (Storage.Fnd.Pswd)
		Storage.Fnd.Pswd.maxLength:=$inMaxChars_i
		
		If (Count parameters>=2)
			Storage.Fnd.Pswd.maxLengthLimit:=$inMaxLimitation_i
		End if 
		
		If (Storage.Fnd.Pswd.maxLength>Storage.Fnd.Pswd.maxLengthLimit)
			Storage.Fnd.Pswd.maxLength:=Storage.Fnd.Pswd.maxLengthLimit
		End if 
		
		// The mirror of what Fnd_Pswd_MinLength does, and of what the dialog's
		//   two pop-up menus have always done to each other.
		If (Storage.Fnd.Pswd.maxLength<Storage.Fnd.Pswd.minLength)
			Storage.Fnd.Pswd.minLength:=Storage.Fnd.Pswd.maxLength
		End if 
		
	End use 
	
End if 

$pswdMaxLength_i:=Num(Storage.Fnd.Pswd.maxLength)
