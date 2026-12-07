//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_TableSeqNoName (->table) --> Text

// Returns the group name for the table's key field sequence number.

// Access: Private

// Parameters: 
//   $tablePointer_ptr : Pointer : A table pointer

// Returns: 
//   $seqNoName_t : Text : The name of the sequence number group

// Created by Dave Batton on Nov 19, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($tablePointer_ptr : Pointer)->$seqNoName_t : Text

$seqNoName_t:="*Table #"+String(Table($tablePointer_ptr))  // Do not localize this! It's not needed, and can cause problems.