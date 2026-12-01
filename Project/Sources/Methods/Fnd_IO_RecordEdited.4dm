//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_RecordEdited ({->table; calling process}) --> Longint

// Call this when a new record has been added.  This routine will take care of
//   adding it to the output list (if any).
// This routine can also be called by the output list process to get the number
//   of the most recently edited record. Once called to get the record number,
//   it clears it so you won't accidentally get it again.

// Access: Shared

// Parameters: 
//   $table_ptr : Pointer : A pointer to the record's table
//   $inCallingProcess_i : Longint : The process number of the output form

// Returns: 
//   $editedRecordNumber_i : Longint : The record number that was edited

// Created by Dave Batton on Aug 28, 2003
// Modified by Dave Batton on Mar 18, 2004
//   Added support for the Fnd_Grid component.
// Modified by Dave Batton on May 23, 2004
//   This routine now also returns the added record number.
//   Made the parameters optional so this can be called just to get the number.
//   Removed the Fnd_Grid specific code.
//   Changed the method type from Private to Protected.
//   Changed the method name from Fnd_IO_RecordAdded to Fnd_IO_RecordEdited.
//      Now it is called for edited records as well as new records.
// Modified by Dave Batton on Feb 7, 2007
//   The table number is now passed to the calling process. The added/modified
//       record number is now returned only if it is a record from the current table.
//       This way we won't try loading a record for the wrong table.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $inCallingProcess_i : Integer)->$editedRecordNumber_i : Integer

var $returnValue_i : Integer

Fnd_IO_Init

$returnValue_i:=No current record

If (Count parameters>=2)
	
	If ($inCallingProcess_i#-1)
		Fnd_IO_AddTableNumber_i:=Table($table_ptr)  // DB070207 - Added
		Fnd_IO_AddRecordNumber_i:=Record number($table_ptr->)
		VARIABLE TO VARIABLE($inCallingProcess_i; Fnd_IO_AddTableNumber_i; Fnd_IO_AddTableNumber_i; Fnd_IO_AddRecordNumber_i; Fnd_IO_AddRecordNumber_i)  // DB070207 - Modified
		POST OUTSIDE CALL($inCallingProcess_i)
	End if 
	
Else 
	If (Fnd_IO_AddTableNumber_i=Table(Fnd_Gen_CurrentTable))  // DB070207 - Added
		$returnValue_i:=Fnd_IO_AddRecordNumber_i
	Else 
		$returnValue_i:=No current record  // DB070207  - Added
	End if 
	Fnd_IO_AddTableNumber_i:=0  // DB070207 - Added
	Fnd_IO_AddRecordNumber_i:=No current record
End if 

$editedRecordNumber_i:=$returnValue_i
