//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_GetLicenseInfo ({feature code}) --> Text

// Returns the name of the registered user.  Returns an empty string
//   if the program hasn't been registered yet.

// Access: Shared

// Parameters: 
//   $inFeatureCode_t : Text : The feature code (optional)

// Returns: 
//   $registeredUserName_t : Text : The name of the registered user

// Created by Dave Batton on Mar 14, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text)->$registeredUserName_t : Text

var $featureCode_t : Text

Fnd_Reg_Init

var $table_ptr; $licenseInfoFld_ptr : Pointer
$table_ptr:=Fnd.Reg.Table_ptr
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
	Fnd_Reg_LoadRegistrationRecord($featureCode_t)
	
	$registeredUserName_t:=$licenseInfoFld_ptr->
End if 
