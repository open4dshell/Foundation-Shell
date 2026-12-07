//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_LoadGroupRecord (group name)

// Called from Fnd_SqNo_Get2 and Fnd_SqNo_GetMany2 to load the specified group record.
// Creates it if it doesn't exist.

// Access: Private

// Parameters: 
//   $groupName_t : Text : The group name

// Returns: Nothing

// Created by Dave Batton on Sep 26, 2007
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($groupName_t : Text)

var $giveUpTime_i : Integer


var $table_ptr; $idFld_ptr; $groupNameFld_ptr; $nextNumberFld_ptr; $designerOnlyFld_ptr : Pointer
$table_ptr:=Fnd.SqNo.Table_ptr
$idFld_ptr:=Fnd.SqNo.IDFld_ptr
$groupNameFld_ptr:=Fnd.SqNo.GroupNameFld_ptr
$nextNumberFld_ptr:=Fnd.SqNo.NextNumberFld_ptr
$designerOnlyFld_ptr:=Fnd.SqNo.DesignerOnlyFld_ptr

QUERY($table_ptr->; $groupNameFld_ptr->=$groupName_t)

If (Records in selection($table_ptr->)=0)  // If this is the first time this sequence number name has been used, we must…
	CREATE RECORD($table_ptr->)  // …create a new record for it.
	$idFld_ptr->:=Sequence number($table_ptr->)
	$groupNameFld_ptr->:=$groupName_t
	$designerOnlyFld_ptr->:=False  // By default we allow administrator access to sequence numbers in the editor.
	$nextNumberFld_ptr->:=1  // Start it out at 1.
	
Else 
	READ WRITE($table_ptr->)  //In case READ ONLY(*) gets called.
	LOAD RECORD($table_ptr->)
	$giveUpTime_i:=Tickcount+Num(Storage.Fnd.SqNo.timeout)
	While ((Locked($table_ptr->)) & (Tickcount<$giveUpTime_i))
		DELAY PROCESS(Current process; 1)
		LOAD RECORD($table_ptr->)
	End while 
End if 

