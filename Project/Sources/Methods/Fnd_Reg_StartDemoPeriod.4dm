//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_StartDemoPeriod ({feature code})

// Call this to begin the demo period.  If the demo period has already
//   been started, this routine will do nothing.

// Access: Shared

// Parameters:
//   $inFeatureCode_t : Text : Feature code (optional)

// Returns: Nothing

// Created by Dave Batton on Mar 14, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text)

var $featureCode_t : Text

Fnd_Reg_Init

var $table_ptr; $idFld_ptr; $featureCodeFld_ptr; $demoDaysFld_ptr; $demoStartDateFld_ptr : Pointer
$table_ptr:=Fnd.Reg.Table_ptr
$idFld_ptr:=Fnd.Reg.IDFld_ptr
$featureCodeFld_ptr:=Fnd.Reg.FeatureCodeFld_ptr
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
	
	If (Fnd_Reg_RegistrationState($featureCode_t)=Fnd_Reg_PreDemo)
		If (Records in selection($table_ptr->)=0)
			CREATE RECORD($table_ptr->)
			$idFld_ptr->:=Sequence number($table_ptr->)
			$featureCodeFld_ptr->:=$featureCode_t
			$demoDaysFld_ptr->:=Num(Storage.Fnd.Reg.defaultDemoDays)  // If the developer set something different, this record already exists.
			
		Else 
			READ WRITE($table_ptr->)
			LOAD RECORD($table_ptr->)
		End if 
		
		$demoStartDateFld_ptr->:=Current date
		Fnd_Reg_SaveRecord(String(Storage.Fnd.Reg.secretKey))
	End if 
End if 
