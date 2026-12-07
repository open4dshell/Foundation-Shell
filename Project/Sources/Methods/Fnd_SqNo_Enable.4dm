//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_Enable (group name{; start number})

// Creates the sequence number group if it doesn't already exist.  Optionally starts
//   the numbering at the specified number.  Otherwise it starts at 1.
// The new group will be editable by the database administrator.
// Doesn't change the [Fnd_SqNo] table's read/write state.

// Access: Shared

// Parameters: 
//   $groupName_t : Text : The group name
//   $inStartNumber_i : Longint : The starting number (optional)

// Returns: Nothing

// Created by Dave Batton on Dec 15, 2003
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($groupName_t : Text; $inStartNumber_i : Integer)

var $startNumber_i : Integer
var $wasReadOnly_b : Boolean


If (Count parameters>=2)
	$startNumber_i:=$inStartNumber_i
Else 
	$startNumber_i:=1
End if 

Fnd_SqNo_Init

var $table_ptr; $idFld_ptr; $groupNameFld_ptr; $nextNumberFld_ptr; $designerOnlyFld_ptr : Pointer
$table_ptr:=Fnd.SqNo.Table_ptr
$idFld_ptr:=Fnd.SqNo.IDFld_ptr
$groupNameFld_ptr:=Fnd.SqNo.GroupNameFld_ptr
$nextNumberFld_ptr:=Fnd.SqNo.NextNumberFld_ptr
$designerOnlyFld_ptr:=Fnd.SqNo.DesignerOnlyFld_ptr

$wasReadOnly_b:=Read only state($table_ptr->)

READ WRITE($table_ptr->)
QUERY($table_ptr->; $groupNameFld_ptr->=$groupName_t)

If (Records in selection($table_ptr->)=0)
	CREATE RECORD($table_ptr->)
	$idFld_ptr->:=Sequence number($table_ptr->)
	$groupNameFld_ptr->:=$groupName_t
End if 

If ($nextNumberFld_ptr-><$startNumber_i)
	$nextNumberFld_ptr->:=$startNumber_i
End if 

If ($designerOnlyFld_ptr->)
	$designerOnlyFld_ptr->:=False  // Make sure the Administrator can access the list.
End if 

SAVE RECORD($table_ptr->)
UNLOAD RECORD($table_ptr->)  // Make sure other users can load the record.

If ($wasReadOnly_b)
	READ ONLY($table_ptr->)
End if 