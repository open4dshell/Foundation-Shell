//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_SaveRegistrationInfo (feature name; personalization; license info; unlock code)

// Save's the specified info into a registration record.
// Doesn't check to make sure the unlock code is valid.
//   We'll assume whoever called us did that.

// Access: Private

// Parameters: 
//   $inFeatureCode_t : Text : Feature name
//   $userName_t : Text : Personalization
//   $licenseInfo_t : Text : License info
//   $unlockCode_t : Text : Unlock code

// Returns: Nothing

// Created by Dave Batton on Mar 14, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text; $userName_t : Text; $licenseInfo_t : Text; $unlockCode_t : Text)

var $featureCode_t : Text

Fnd_Reg_Init

var $table_ptr; $idFld_ptr; $featureCodeFld_ptr; $demoDaysFld_ptr; $unlockCodeFld_ptr; $userNameFld_ptr; $licenseInfoFld_ptr : Pointer
$table_ptr:=Fnd.Reg.Table_ptr
$idFld_ptr:=Fnd.Reg.IDFld_ptr
$featureCodeFld_ptr:=Fnd.Reg.FeatureCodeFld_ptr
$demoDaysFld_ptr:=Fnd.Reg.DemoDaysFld_ptr
$unlockCodeFld_ptr:=Fnd.Reg.UnlockCodeFld_ptr
$userNameFld_ptr:=Fnd.Reg.UserNameFld_ptr
$licenseInfoFld_ptr:=Fnd.Reg.LicenseInfoFld_ptr

If (Fnd_Reg_IsActive)  // False without a [Fnd_Reg] table
	$featureCode_t:=$inFeatureCode_t
	
	If ($featureCode_t="")
		$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
	End if 
	
	READ WRITE($table_ptr->)
	
	QUERY($table_ptr->; $featureCodeFld_ptr->=$featureCode_t)
	
	Case of 
		: (Records in selection($table_ptr->)=0)
			CREATE RECORD($table_ptr->)
			$idFld_ptr->:=Sequence number($table_ptr->)
			$featureCodeFld_ptr->:=$featureCode_t
			$demoDaysFld_ptr->:=Num(Storage.Fnd.Reg.defaultDemoDays)
			
		: (Records in selection($table_ptr->)=1)
			Fnd_Reg_VerifyRecord
			
		Else 
			Fnd_Reg_ResolveDuplicates($featureCode_t)  // Reports, keeps one, deletes the rest.
			
			If (Records in selection($table_ptr->)=1)
				Fnd_Reg_VerifyRecord
			End if 
	End case 
	
	// If we got this far we should have one record loaded.
	$userNameFld_ptr->:=$userName_t
	$licenseInfoFld_ptr->:=$licenseInfo_t
	$unlockCodeFld_ptr->:=$unlockCode_t
	Fnd_Reg_SaveRecord(String(Storage.Fnd.Reg.secretKey))
	
	UNLOAD RECORD($table_ptr->)
End if 
