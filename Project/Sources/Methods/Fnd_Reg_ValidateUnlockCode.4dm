//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_ValidateUnlockCode (secret key; feature code; user name; license info; unlock code; format) --> Boolean

// Returns True if a valid unlock code was passed for the specified
//   product number and user name.
// Strip any license info before calling.

// Access: Private

// Parameters: 
//   $secretKey_t : Text : The unique product secret key
//   $featureCode_t : Text : The feature code
//   $personalization_t : Text : The user name
//   $licenseInfo_t : Text : The license information
//   $enteredUnlockCode_t : Text : The user-entered unlock code
//   $format_t : Text : The license code format string

// Returns: 
//   $valid_b : Boolean : True if the entered unlock code equals the generated unlock code

// Created by Dave Batton on Mar 14, 2003
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($secretKey_t : Text; $featureCode_t : Text; $personalization_t : Text; $licenseInfo_t : Text; $enteredUnlockCode_t : Text; $format_t : Text)->$valid_b : Boolean

var $expectedUnlockCode_t : Text
var $character_t : Text
var $position_i : Integer


// We require the developer to call Fnd_Reg_SetSecretKey first, so String(Storage.Fnd.Reg.secretKey) (which we pass to this method) should have a value.
If ($secretKey_t="")
	Fnd_Gen_BugAlert(Current method name; "Fnd_Reg_SetSecretKey must be called before calling any other "+"Foundation Registration routines.")
End if 

If ($enteredUnlockCode_t#"")
	$expectedUnlockCode_t:=$secretKey_t+"::"+$featureCode_t+"::"+$personalization_t+"::"+$licenseInfo_t
	$expectedUnlockCode_t:=Fnd_Text_TextToMD5($expectedUnlockCode_t)
	$expectedUnlockCode_t:=Fnd_Reg_Format($expectedUnlockCode_t; $format_t)
	
	$valid_b:=($expectedUnlockCode_t=$enteredUnlockCode_t)
	
	
Else 
	$valid_b:=False
End if 
