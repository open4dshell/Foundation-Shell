//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_DemoDays ({feature code{; days}}) --> Number

// Allows the developer to set and get the number of demo days for the specified feature.
// This routine does not modify the expiration date if it has already been set.

// Access: Shared

// Parameters: 
//   $inFeatureCode_t : Text : Feature code (optional)
//   $inDays_i : Longint : The number of days (optional)

// Returns: 
//   $days_i : Longint : The number of days

// Created by Dave Batton on Apr 24, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text; $inDays_i : Integer)->$days_i : Integer

var $featureCode_t : Text

Fnd_Reg_Init

var $table_ptr; $idFld_ptr; $featureCodeFld_ptr; $demoDaysFld_ptr : Pointer
$table_ptr:=Fnd.Reg.Table_ptr
$idFld_ptr:=Fnd.Reg.IDFld_ptr
$featureCodeFld_ptr:=Fnd.Reg.FeatureCodeFld_ptr
$demoDaysFld_ptr:=Fnd.Reg.DemoDaysFld_ptr

If (Fnd_Reg_IsActive)  // False without a [Fnd_Reg] table
	If (Count parameters>=1)
		$featureCode_t:=$inFeatureCode_t
		If ($featureCode_t="")
			$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
		End if 
	Else 
		$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
	End if 
	
	If (Count parameters>=2)
		$days_i:=$inDays_i
		READ WRITE($table_ptr->)
	Else 
		$days_i:=Num(Storage.Fnd.Reg.defaultDemoDays)
		READ ONLY($table_ptr->)
	End if 
	
	Fnd_Reg_LoadRegistrationRecord($featureCode_t)
	
	// Create a registration record for this feature if it doesn't already exist.
	Case of 
		: (Records in selection($table_ptr->)=0)
			If (Count parameters>=2)  // Only if we're trying to set it.
				CREATE RECORD($table_ptr->)
				$idFld_ptr->:=Sequence number($table_ptr->)
				$featureCodeFld_ptr->:=$featureCode_t
				$demoDaysFld_ptr->:=$days_i
				Fnd_Reg_SaveRecord(String(Storage.Fnd.Reg.secretKey))
			End if 
			
			
		: (Records in selection($table_ptr->)=1)
			If (Count parameters>=2)  // Only if we're trying to set it.
				If ($demoDaysFld_ptr->#$days_i)  // Only if it needs to be modified.
					$demoDaysFld_ptr->:=$days_i
					Fnd_Reg_SaveRecord(String(Storage.Fnd.Reg.secretKey))
				End if 
			Else 
				$days_i:=$demoDaysFld_ptr->
			End if 
	End case 
	
	
	UNLOAD RECORD($table_ptr->)
End if 
