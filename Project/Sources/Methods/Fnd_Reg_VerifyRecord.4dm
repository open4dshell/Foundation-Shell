//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_VerifyRecord

// Makes sure the current [Fnd_Reg] record's Checksum field is correct.
// If not, the record is updated so that it is expired. Theoretically this will
//   happen only if the user tampers with a [Fnd_Reg] record. Otherwise
//   processing is allowed to continue uninterrupted.
// Assumes that there is exactly one record in the current selection.
// Fnd_Reg_SaveRecord is called to set the checksum.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Apr 24, 2005
// Modified by Gary Boudreaux on Dec 22, 2008
//   Removed extraneous description of $1 in header info
//   NOTE: does this method need to check for deleted fields?
// Modified by: Walt Nelson (3/16/10) per Barclay Berry 
//  mac string(!1/1/2010!) will return 1/1/10 and on windows it will return 1/1/2010
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process, where it reports a bad record with Fnd_Gen_BugAlert
// ----------------------------------------------------

var $text_t : Text
var $field_i; $lastFieldNumber_i : Integer
var $field_ptr : Pointer

Fnd_Reg_Init

var $table_ptr; $demoDaysFld_ptr; $demoStartDateFld_ptr; $unlockCodeFld_ptr; $userNameFld_ptr; $licenseInfoFld_ptr; $checksumFld_ptr : Pointer
$table_ptr:=Fnd.Reg.Table_ptr
$demoDaysFld_ptr:=Fnd.Reg.DemoDaysFld_ptr
$demoStartDateFld_ptr:=Fnd.Reg.DemoStartDateFld_ptr
$unlockCodeFld_ptr:=Fnd.Reg.UnlockCodeFld_ptr
$userNameFld_ptr:=Fnd.Reg.UserNameFld_ptr
$licenseInfoFld_ptr:=Fnd.Reg.LicenseInfoFld_ptr
$checksumFld_ptr:=Fnd.Reg.ChecksumFld_ptr

If (Fnd_Reg_IsActive)  // False without a [Fnd_Reg] table
	If (Records in selection($table_ptr->)=1)  // We're supposed to make sure we have just one record before calling this method.
		$text_t:=String(Storage.Fnd.Reg.secretKey)
		$lastFieldNumber_i:=Fnd_Shell_CommandWrapper("Get last field number"; $table_ptr)
		
		For ($field_i; 1; $lastFieldNumber_i)
			$field_ptr:=Field(Table($table_ptr); $field_i)
			
			Case of 
				: ($field_ptr=($checksumFld_ptr))
					// Don't use this in the calculation.
					
				: (Type($field_ptr->)=Is date)  // Modified by: Walt Nelson (3/16/10)
					$text_t:=$text_t+String(Year of($field_ptr->))+String(Month of($field_ptr->))+String(Day of($field_ptr->))
					//End Modified by: Walt Nelson (3/16/10)
				: (Type($field_ptr->)#Is alpha field)  // We're not using text fields or Booleans.
					$text_t:=$text_t+String($field_ptr->)  // So this works on all other data types.
					
				Else 
					$text_t:=$text_t+$field_ptr->
			End case 
			
		End for 
		
		If ($checksumFld_ptr->#Fnd_Text_TextToMD5($text_t))
			// The checksum didn't match. Update the record so that it is expired.
			// This should never happen, but we handle it just in case.
			READ WRITE($table_ptr->)
			LOAD RECORD($table_ptr->)
			$unlockCodeFld_ptr->:=""
			$userNameFld_ptr->:=""
			$licenseInfoFld_ptr->:=""
			$demoDaysFld_ptr->:=Num(Storage.Fnd.Reg.defaultDemoDays)
			$demoStartDateFld_ptr->:=Current date-Num(Storage.Fnd.Reg.defaultDemoDays)-1
			Fnd_Reg_SaveRecord(String(Storage.Fnd.Reg.secretKey))
			READ ONLY($table_ptr->)
			LOAD RECORD($table_ptr->)  // SaveRecord unloads it; the caller reads the fields next (FND-94)
			
			If (Fnd_Shell_IsPreemptive)
				Fnd_Gen_BugAlert(Current method name; Fnd_Gen_GetString("Fnd_Reg"; "BadRegRecord"))
				
			Else 
				EXECUTE METHOD("Fnd_Reg_Alert"; *; Fnd_Gen_GetString("Fnd_Reg"; "BadRegRecord"))  // By name, so the compiler does not follow it
			End if 
		End if 
		
	Else 
		// Unreachable since FND-87: the callers resolve duplicates first.
		Fnd_Gen_BugAlert2(Current method name; "There are "+String(Records in selection($table_ptr->))+" records in the selection. There should be only one."; New object("seconds"; 10))
	End if 
End if 
