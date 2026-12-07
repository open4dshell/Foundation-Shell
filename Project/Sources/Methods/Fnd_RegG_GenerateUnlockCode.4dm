//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_RegG_GenerateUnlockCode (secret key; feature code; user name; {license info{; format}}) --> Text

// Returns a registration/unlock code based on the product number and user name.

// Fnd_Reg licenses the host developer's application, not Foundation: it shows the
//   host's demo and registration dialogs and checks the unlock codes the host issues.
// Security: Fnd_RegG_GenerateUnlockCode ships in Foundation's source, so a host must
//   set its own key with Fnd_Reg_SetSecretKey at startup. The MD5-based codes deter
//   casual copying only; they are not copy protection.

// Access: Shared

// Parameters: 
//   $secretKey_t : Text : The unique product secret key
//   $inFeatureCode_t : Text : The feature code
//   $personalization_t : Text : The user name
//   $inLicenseInfo_t : Text : The license information (optional)
//   $inFormat_t : Text : The unlock code format (optional)

// Returns: 
//   $unlockCode_t : Text : The unlock code

// Created by Dave Batton on Dec 15, 2003
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($secretKey_t : Text; $inFeatureCode_t : Text; $personalization_t : Text; $inLicenseInfo_t : Text; $inFormat_t : Text)->$unlockCode_t : Text

var $featureCode_t; $licenseInfo_t; $format_t : Text

$featureCode_t:=$inFeatureCode_t
If (Count parameters>=4)
	$licenseInfo_t:=$inLicenseInfo_t
Else 
	$licenseInfo_t:=""
End if 

Fnd_RegG_Init

If (Count parameters>=5)
	$format_t:=$inFormat_t
Else 
	$format_t:=Storage.Fnd.RegG.unlockCodeFormat
End if 

If ($featureCode_t="")
	$featureCode_t:=Storage.Fnd.RegG.defaultFeatureCode
End if 

If ($format_t="")
	$format_t:=Storage.Fnd.RegG.unlockCodeFormat
End if 

$unlockCode_t:=""

If (($secretKey_t#"") & ($personalization_t#""))
	$unlockCode_t:=$secretKey_t+"::"+$featureCode_t+"::"+$personalization_t+"::"+$licenseInfo_t
	$unlockCode_t:=Fnd_Text_TextToMD5($unlockCode_t)
	$unlockCode_t:=Fnd_RegG_Format($unlockCode_t; $format_t)
	$unlockCode_t:=Uppercase($unlockCode_t)
	
	If ($licenseInfo_t#"")
		$unlockCode_t:=$unlockCode_t+"/"+$licenseInfo_t
	End if 
End if 

