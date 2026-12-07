//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_Set (sequence number group name; next number)

// This routine sets the next number in the sequence, and clears out any numbers
//   in the reuse 

// Sets the OK variable to 1 if successful.

// Access: Shared

// Parameters: 
//   $groupName_t : Text : The group name
//   $nextSeqNo_i : Longint : The new next number in the sequence

// Returns: Nothing

// Created by Dave Batton on Nov 5, 2003
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Modified by Dave Batton on Sep 24, 2007
//   Changed the $seqNoName_t variable name to $groupName_t.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($groupName_t : Text; $nextSeqNo_i : Integer)

var $giveUpTime_i : Integer


Fnd_SqNo_Init

var $table_ptr; $idFld_ptr; $groupNameFld_ptr; $nextNumberFld_ptr; $recycleBinFld_ptr; $designerOnlyFld_ptr : Pointer
$table_ptr:=Fnd.SqNo.Table_ptr
$idFld_ptr:=Fnd.SqNo.IDFld_ptr
$groupNameFld_ptr:=Fnd.SqNo.GroupNameFld_ptr
$nextNumberFld_ptr:=Fnd.SqNo.NextNumberFld_ptr
$recycleBinFld_ptr:=Fnd.SqNo.RecycleBinFld_ptr
$designerOnlyFld_ptr:=Fnd.SqNo.DesignerOnlyFld_ptr

If (In transaction)
	Fnd_Gen_BugAlert("Fnd_SqNo_Set"; "This method may not be called from within a transaction.")
End if 

READ WRITE($table_ptr->)
QUERY($table_ptr->; $groupNameFld_ptr->=$groupName_t)  // Find the record for the specified name.

If (Records in selection($table_ptr->)=0)  // If this is the first time this sequence number name has been used, we must…
	CREATE RECORD($table_ptr->)  // …create a new record for it.
	$idFld_ptr->:=Sequence number($table_ptr->)
	$groupNameFld_ptr->:=$groupName_t
	$designerOnlyFld_ptr->:=False  // By default we allow administrator access to sequence numbers in the editor.
	
Else 
	LOAD RECORD($table_ptr->)
	
	If (Locked($table_ptr->))
		$giveUpTime_i:=Tickcount+Num(Storage.Fnd.SqNo.timeout)
		While ((Locked($table_ptr->)) & (Tickcount<$giveUpTime_i))
			DELAY PROCESS(Current process; 1)  // We're in a hurry here. Be nice, but not too nice.
			LOAD RECORD($table_ptr->)  // Try again.
		End while 
	End if 
End if 

If (Locked($table_ptr->))
	OK:=0  // We're unable to get a number. Let the calling process know.
Else 
	ARRAY LONGINT($aNumbersToReuse; 0)
	VARIABLE TO BLOB($aNumbersToReuse; $recycleBinFld_ptr->)  // Wipe out any numbers stored in the blob.
	$nextNumberFld_ptr->:=$nextSeqNo_i  // Set the value for the next sequence number to be used.
	SAVE RECORD($table_ptr->)  // Either way, we need to save the record.
	OK:=1
End if 

UNLOAD RECORD($table_ptr->)  // Make sure other users can load the record.