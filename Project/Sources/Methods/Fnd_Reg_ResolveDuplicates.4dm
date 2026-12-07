//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_ResolveDuplicates (feature code)

// Call it when a query by feature code found more than one [Fnd_Reg] record.
// Keeps the first record whose unlock code validates, or the record with the highest ID
//   when none does, and deletes the rest. It reports through Fnd_Gen_BugAlert2 and never
//   aborts. On return the selection holds the kept record as the current record, in the
//   read mode the table was in when this was called.

// Access: Private

// Parameters:
//   $featureCode_t : Text : The feature code the duplicates share

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-10-28
// ----------------------------------------------------

#DECLARE($featureCode_t : Text)

var $readOnly_b; $validFound_b : Boolean
var $count_i; $index_i; $keepIndex_i; $highestIndex_i; $highestID_i; $validIndex_i; $id_i : Integer

Fnd_Reg_Init

var $table_ptr; $idFld_ptr; $featureCodeFld_ptr; $unlockCodeFld_ptr; $userNameFld_ptr; $licenseInfoFld_ptr : Pointer
$table_ptr:=Fnd.Reg.Table_ptr
$idFld_ptr:=Fnd.Reg.IDFld_ptr
$featureCodeFld_ptr:=Fnd.Reg.FeatureCodeFld_ptr
$unlockCodeFld_ptr:=Fnd.Reg.UnlockCodeFld_ptr
$userNameFld_ptr:=Fnd.Reg.UserNameFld_ptr
$licenseInfoFld_ptr:=Fnd.Reg.LicenseInfoFld_ptr

If (Fnd_Reg_IsActive)  // False without a [Fnd_Reg] table
	$readOnly_b:=Read only state($table_ptr->)
	READ WRITE($table_ptr->)
	
	QUERY($table_ptr->; $featureCodeFld_ptr->=$featureCode_t)
	$count_i:=Records in selection($table_ptr->)
	
	If ($count_i>1)
		// Not modal: the notification dismisses itself after 10 seconds, and nothing is shown during a test run.
		Fnd_Gen_BugAlert2(Current method name; "There were "+String($count_i)+" records for feature code \""+$featureCode_t+"\". One was kept and the others deleted."; New object("seconds"; 10))
		
		FIRST RECORD($table_ptr->)
		
		For ($index_i; 1; $count_i)
			
			$id_i:=$idFld_ptr->
			
			If (($index_i=1) || ($id_i>$highestID_i))
				$highestID_i:=$id_i
				$highestIndex_i:=$index_i
			End if 
			
			If ((Not($validFound_b)) && (Fnd_Reg_ValidateUnlockCode(String(Storage.Fnd.Reg.secretKey); $featureCode_t; $userNameFld_ptr->; $licenseInfoFld_ptr->; $unlockCodeFld_ptr->; String(Storage.Fnd.Reg.unlockCodeFormat))))
				$validFound_b:=True
				$validIndex_i:=$index_i
			End if 
			
			NEXT RECORD($table_ptr->)
		End for 
		
		If ($validFound_b)
			$keepIndex_i:=$validIndex_i
		Else 
			$keepIndex_i:=$highestIndex_i
		End if 
		
		
		// Downwards, so deleting a record leaves the positions still to be visited unchanged.
		For ($index_i; $count_i; 1; -1)
			
			If ($index_i#$keepIndex_i)
				GOTO SELECTED RECORD($table_ptr->; $index_i)
				DELETE RECORD($table_ptr->)
			End if 
			
		End for 
	End if 
	
	If ($readOnly_b)
		READ ONLY($table_ptr->)
	End if 
	
	QUERY($table_ptr->; $featureCodeFld_ptr->=$featureCode_t)  // The kept record, loaded in the caller's read mode.
End if 
