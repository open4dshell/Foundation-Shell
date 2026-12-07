//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_GetExpirationDate ({feature code}) --> Date

// Gets the feature's expiration date. This is calculated by adding the
//   number of demo days to the date the demo period was started.
// If the demo hasn't been started, the number of demo days is
//   added to the current date, and the resulting date is returned.

// Access: Shared

// Parameters: 
//   $inFeatureCode_t : Text : The feature code (optional)

// Returns: 
//   $expirationDate_d : Date : The expiration date

// Created by Dave Batton on Jul 31, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text)->$expirationDate_d : Date

var $featureCode_t : Text

Fnd_Reg_Init

var $table_ptr; $demoDaysFld_ptr; $demoStartDateFld_ptr : Pointer
$table_ptr:=Fnd.Reg.Table_ptr
$demoDaysFld_ptr:=Fnd.Reg.DemoDaysFld_ptr
$demoStartDateFld_ptr:=Fnd.Reg.DemoStartDateFld_ptr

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
	
	Case of 
		: ($demoStartDateFld_ptr->#!00-00-00!)
			$expirationDate_d:=Add to date($demoStartDateFld_ptr->; 0; 0; $demoDaysFld_ptr->)
		: ($demoDaysFld_ptr->>0)  // The demo has not started, but a period was set (FND-90)
			$expirationDate_d:=Add to date(Current date; 0; 0; $demoDaysFld_ptr->)
		Else   // No record was found. 
			$expirationDate_d:=Add to date(Current date; 0; 0; Num(Storage.Fnd.Reg.defaultDemoDays))
	End case 
End if 
