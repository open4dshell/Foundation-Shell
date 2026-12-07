//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_SetRecordID ({->table})

// Assigns a sequential number to the specified table's ID field. Assumes the number
//   will not be seen by the end user, so the number can't be returned for reuse.
// If no table is specified, either the current form table or the trigger table will be used.
//   A preemptive process has no form, so outside a trigger it must specify the table.

// Access: Shared

// Parameters: 
//   $inTable_ptr : Pointer : A pointer to the table for which to return a number (optional)

// Returns: Nothing

// Created by Dave Batton on Nov 19, 2003
// Modified by Dave Batton on Jun 30, 2007
//   Fixed an incorrect parameter that was being passed to the Fnd_SqNo_TableSeqNoName method.
// Modified by Dave Batton on Sep 24, 2007
//   Changed the $seqNoName_t variable name to $groupName_t.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

#DECLARE($inTable_ptr : Pointer)

var $table_ptr; $keyField_ptr : Pointer
var $groupName_t : Text
var $level_i; $event_i; $table_i; $record_i : Integer

Case of 
	: (Count parameters>=1)
		$table_ptr:=$inTable_ptr
	: (Trigger level>0)
		TRIGGER PROPERTIES(Trigger level; $event_i; $table_i; $record_i)
		$table_ptr:=Table($table_i)
	Else 
		//%T-
		$table_ptr:=Current form table  // Not thread-safe, but a preemptive process has no form
		//%T+
End case 

Fnd_SqNo_Init

$keyField_ptr:=Fnd_SqNo_IDFieldPtr($table_ptr)

If ($keyField_ptr->=0)  // Don't modify this value if it's anything other than zero.
	$groupName_t:=Fnd_SqNo_TableSeqNoName($table_ptr)  // DB070630 - I was passing $keyField_ptr here rather than $table_ptr. Oops!
	$keyField_ptr->:=Fnd_SqNo_Get($groupName_t)
End if 