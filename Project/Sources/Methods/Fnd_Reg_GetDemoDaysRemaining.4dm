//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_GetDemoDaysRemaining ({feature code}) --> Number

// Returns the number of days left in the demo. Calculated by adding
//   the number of demo days to the demo start date.
// If the demo hasn't been started, the number of demo days is returned.

// Access: Shared

// Parameters: 
//   $inFeatureCode_t : Text : The feature code (optional)

// Returns: 
//   $days_i : Longint : Days remaining

// Created by Dave Batton on Aug 1, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text)->$days_i : Integer

var $featureCode_t : Text
var $expirationDate_d : Date

Fnd_Reg_Init

If (Count parameters>=1)
	$featureCode_t:=$inFeatureCode_t
	If ($featureCode_t="")
		$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
	End if 
Else 
	$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
End if 

$expirationDate_d:=Fnd_Reg_GetExpirationDate($featureCode_t)

If ($expirationDate_d=!00-00-00!)
	$days_i:=Fnd_Reg_DemoDays($featureCode_t)
	
Else 
	$days_i:=$expirationDate_d-Current date
End if 

