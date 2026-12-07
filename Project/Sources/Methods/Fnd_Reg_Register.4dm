//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_Register (feature code; unlock code; user name)

// Call to register the product.  Sets the OK variable to 1 if the product gets registered.
//   Sets the Error variable if there's a problem.
// This doesn't check to see if it's already been registered, so it can be called
//   to change the registration at any time.  But only does the update if the
//   user name and unlock code are valid.

// Access: Private

// Parameters: 
//   $inFeatureCode_t : Text : The feature code
//   $inUnlockCode_t : Text : Unlock code
//   $userName_t : Text : User name

// Returns: Nothing

// Created by Dave Batton on Mar 14, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text; $inUnlockCode_t : Text; $userName_t : Text)

var $featureCode_t; $unlockCode_t; $licenseInfo_t : Text
var $position_i : Integer

Fnd_Reg_Init

If (Fnd_Reg_IsActive)  // False without a [Fnd_Reg] table
	$featureCode_t:=$inFeatureCode_t
	$unlockCode_t:=$inUnlockCode_t
	
	If ($featureCode_t="")
		$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
	End if 
	
	Error:=0
	
	$position_i:=Position("/"; $unlockCode_t)
	If ($position_i>0)
		$licenseInfo_t:=Substring($unlockCode_t; $position_i+1)
		$unlockCode_t:=Substring($unlockCode_t; 1; $position_i-1)
	End if 
	
	If (Fnd_Reg_ValidateUnlockCode(String(Storage.Fnd.Reg.secretKey); $featureCode_t; $userName_t; $licenseInfo_t; $unlockCode_t; String(Storage.Fnd.Reg.unlockCodeFormat)))
		Fnd_Reg_SaveRegistrationInfo($featureCode_t; $userName_t; $licenseInfo_t; $unlockCode_t)
		
	Else 
		Error:=18901  // Incorrect registration info entered.
	End if 
	
	If (Error=0)
		OK:=1
	Else 
		OK:=0
	End if 
	
Else 
	OK:=0
End if 
