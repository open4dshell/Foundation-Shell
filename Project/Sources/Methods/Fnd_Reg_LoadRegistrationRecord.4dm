//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_LoadRegistrationRecord ({feature code})

// Searches for the registration record for the specified feature. If one is found,
//   it is checked to make sure it hasn't been tampered with.

// Access: Private

// Parameters: 
//   $inFeatureCode_t : Text : The feature code (optional)

// Returns: Nothing

// Created by Dave Batton on Apr 27, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text)

var $featureCode_t : Text

Fnd_Reg_Init

var $table_ptr; $featureCodeFld_ptr : Pointer
$table_ptr:=Fnd.Reg.Table_ptr
$featureCodeFld_ptr:=Fnd.Reg.FeatureCodeFld_ptr

If (Fnd_Reg_IsActive)  // False without a [Fnd_Reg] table
	If (Count parameters>=1)
		$featureCode_t:=$inFeatureCode_t
		If ($featureCode_t="")
			$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
		End if 
	Else 
		$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
	End if 
	
	QUERY($table_ptr->; $featureCodeFld_ptr->=$featureCode_t)
	
	Case of 
		: (Records in selection($table_ptr->)=0)
			// No problem.
			
		: (Records in selection($table_ptr->)=1)
			Fnd_Reg_VerifyRecord  // Make sure it's good.
			
		Else 
			Fnd_Reg_ResolveDuplicates($featureCode_t)  // Reports, keeps one, deletes the rest.
			
			If (Records in selection($table_ptr->)=1)
				Fnd_Reg_VerifyRecord
			End if 
	End case 
End if 
