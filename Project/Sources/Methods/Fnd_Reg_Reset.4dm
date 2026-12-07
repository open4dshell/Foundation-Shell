//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_Reset ({feature code})

// Clears out the start date and other information for the specified feature.

// Access: Shared

// Parameters: 
//   $inFeatureCode_t : Text : The feature code (optional)

// Returns: Nothing

// Created by Dave Batton on Jan 29, 2006
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text)

var $featureCode_t; $dbName_t : Text
var $entry_o : Object

Fnd_Reg_Init

var $table_ptr : Pointer
$table_ptr:=Fnd.Reg.Table_ptr

If (Fnd_Reg_IsActive)  // False without a [Fnd_Reg] table
	If (Count parameters>=1)
		$featureCode_t:=$inFeatureCode_t
		If ($featureCode_t="")
			$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
		End if 
	Else 
		$featureCode_t:=String(Storage.Fnd.Reg.defaultFeatureCode)
	End if 
	
	If ($featureCode_t=String(Storage.Fnd.Reg.defaultFeatureCode))
		$dbName_t:=Fnd_Gen_GetDatabaseInfo("DatabaseName")
		$entry_o:=Fnd_Reg_FeatureEntry($featureCode_t)
		Use ($entry_o)
			$entry_o.name:=$dbName_t
			$entry_o.buyNowURL:=""
			$entry_o.demoMessage:=""
		End use 
	Else 
		Use (Storage.Fnd.Reg.features)
			OB REMOVE(Storage.Fnd.Reg.features; Uppercase($featureCode_t))
		End use 
	End if 
	
	READ WRITE($table_ptr->)
	Fnd_Reg_LoadRegistrationRecord($featureCode_t)
	DELETE RECORD($table_ptr->)
End if 
