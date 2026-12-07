//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_GetUnlockCode ({feature code}) --> Text

// Returns the unlock code that's been entered into the data file.
//   Returns an empty string if the program hasn't been registered yet.

// Access: Private

// Parameters: 
//   $inFeatureCode_t : Text : The name of the feature in question (optional)

// Returns: 
//   $unlockCode_t : Text : The feature's unlock code

// Created by Dave Batton on August 16, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text)->$unlockCode_t : Text

var $featureCode_t : Text

Fnd_Reg_Init

var $table_ptr; $unlockCodeFld_ptr : Pointer
$table_ptr:=Fnd.Reg.Table_ptr
$unlockCodeFld_ptr:=Fnd.Reg.UnlockCodeFld_ptr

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
	
	$unlockCode_t:=$unlockCodeFld_ptr->
End if 
