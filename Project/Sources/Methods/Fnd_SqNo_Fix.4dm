//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_Fix (->table)

// Fixeds the next number for the tables ID field by finding the highest
//   number used so far and adding one to it.

// Access: Shared

// Parameters:
//   $tablePtr : Pointer : A pointer to the table to fix

// Returns: Nothing

// Created by Dave Batton on Nov 19, 2003
// Modified by Dave Batton on Feb 28, 2006
//   Replaced an unnecessary call to Fnd_VS_TableName with a call to Table name.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($tablePtr : Pointer)

var $keyFieldPtr : Pointer
var $readOnly : Boolean
var $seqNoName : Text
var $nextSeqNo : Integer

// The code in this method primarily just figures out the last sequence number 
//   used in the specified table.  The SeqNoReset method does the work of 
//   updating the sequence number record.

Fnd_SqNo_Init

$keyFieldPtr:=Fnd_SqNo_IDFieldPtr($tablePtr)

// Just an extra check to be safe.
If (Type($keyFieldPtr->)#Is longint)
	Fnd_Gen_BugAlert("Fnd_SqNo_Fix"; "The ID field type specified for the ["+Table name($tablePtr)+"] table in the Fnd_Hook_SqNo_SetIDField method must be a Long Integer.")
End if 

// We'll save the current record selection, just to be safe.
CUT NAMED SELECTION($tablePtr->; "Fnd_SqNo_SavedSelection")

// We'll also need to restore the read-write state.
$readOnly:=Read only state($tablePtr->)

READ ONLY($tablePtr->)
SCAN INDEX($keyFieldPtr->; 1; <)
$nextSeqNo:=$keyFieldPtr->+1

$seqNoName:=Fnd_SqNo_TableSeqNoName($tablePtr)
Fnd_SqNo_Set($seqNoName; $nextSeqNo)

// Restore the read-write state.
If (Not($readOnly))
	READ WRITE($tablePtr->)
End if 

// Restore the selection.
USE NAMED SELECTION("Fnd_SqNo_SavedSelection")