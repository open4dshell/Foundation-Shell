//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_RegistrationState ({feature code}) --> Longint

// Returns the current registration state.
// It can be one of these constants:
//   Fnd_Reg_PreDemo 
//   Fnd_Reg_Demo 
//   Fnd_Reg_Expired 
//   Fnd_Reg_Registered 

// Access: Shared

// Parameters: 
//   $inFeatureCode_t : Text : The feature code (optional)

// Returns: 
//   $state_i : Longint : The current registration state

// Created by Dave Batton on Mar 14, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text)->$state_i : Integer

var $featureCode_t : Text
var $expirationDate_d : Date

$state_i:=Fnd_Reg_Expired  // The default, and the answer while Fnd_Reg is inactive.

Fnd_Reg_Init

var $table_ptr; $demoStartDateFld_ptr; $unlockCodeFld_ptr; $userNameFld_ptr; $licenseInfoFld_ptr : Pointer
$table_ptr:=Fnd.Reg.Table_ptr
$demoStartDateFld_ptr:=Fnd.Reg.DemoStartDateFld_ptr
$unlockCodeFld_ptr:=Fnd.Reg.UnlockCodeFld_ptr
$userNameFld_ptr:=Fnd.Reg.UserNameFld_ptr
$licenseInfoFld_ptr:=Fnd.Reg.LicenseInfoFld_ptr

If (Fnd_Reg_IsActive)  // False without a [Fnd_Reg] table
	If (Count parameters>=1)
		$featureCode_t:=$inFeatureCode_t
		If ($featureCode_t="")
			$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
		End if 
	Else 
		$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
	End if 
	
	READ ONLY($table_ptr->)
	$expirationDate_d:=Fnd_Reg_GetExpirationDate($featureCode_t)  // Fnd_Reg_GetExpirationDate is loading the [Fnd_Reg] record for us.
	
	Case of 
		: (Records in selection($table_ptr->)=0)
			$state_i:=Fnd_Reg_PreDemo
			
		: (Fnd_Reg_ValidateUnlockCode(String(Storage.Fnd.Reg.secretKey); $featureCode_t; $userNameFld_ptr->; $licenseInfoFld_ptr->; $unlockCodeFld_ptr->; String(Storage.Fnd.Reg.unlockCodeFormat)))
			$state_i:=Fnd_Reg_Registered
			
		: ($demoStartDateFld_ptr->=!00-00-00!)
			$state_i:=Fnd_Reg_PreDemo
			
		: (Current date<$demoStartDateFld_ptr->)
			// This prevents the user from setting the clock forward before starting
			//   the demo period to get an extended demo period.
			$state_i:=Fnd_Reg_Expired
			
		: (Current date<$expirationDate_d)  // Did < rather than <= on purpose, so it matches other code.
			$state_i:=Fnd_Reg_Demo
	End case 
End if 
