//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_GetUserName ({feature code}) --> Text

// Returns the user name that has been saved in the registration record (if any).

// Access: Shared

// Parameters: 
//   $inFeatureCode_t : Text : Feature name (optional)

// Returns: 
//   $registeredUserName_t : Text : The registered user's name

// Created by Dave Batton on Apr 27, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text)->$registeredUserName_t : Text

var $featureCode_t : Text

Fnd_Reg_Init

var $userNameFld_ptr : Pointer
$userNameFld_ptr:=Fnd.Reg.UserNameFld_ptr

If (Fnd_Reg_IsActive)  // False without a [Fnd_Reg] table
	If (Count parameters>=1)
		$featureCode_t:=$inFeatureCode_t
		If ($featureCode_t="")
			$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
		End if 
	Else 
		$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
	End if 
	
	Fnd_Reg_LoadRegistrationRecord($featureCode_t)
	
	$registeredUserName_t:=$userNameFld_ptr->
End if 
