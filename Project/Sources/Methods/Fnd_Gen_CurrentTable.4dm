//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CurrentTable ({->table}) --> Pointer

// Returns a pointer to the current table. If no table is current, a nil
//   pointer is returned.
// Pass a pointer to a table to this routine to make it the current table.

// Access: Shared

// Parameters: 
//   $inPointerTableMake_ptr : Pointer : A pointer to the table to make current (optional)

// Returns: 
//   $currentTable_ptr : Pointer : The current table

// Created by Dave Batton on Nov 28, 2003
// Modified by Dave Batton on Jan 24, 2004
//   Now returns a pointer to the current form table or the current trigger
//   table if no other table has been specified.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

#DECLARE($inPointerTableMake_ptr : Pointer)->$currentTable_ptr : Pointer

var $event_i; $table_i; $record_i : Integer
var $table_ptr : Pointer  // A nil pointer is held as Null on Fnd.Gen, so work on a copy

Fnd_Gen_Init

If (Count parameters>=1)
	Fnd.Gen.CurrentTable_ptr:=$inPointerTableMake_ptr
End if 

If (Fnd.Gen.CurrentTable_ptr#Null)
	$table_ptr:=Fnd.Gen.CurrentTable_ptr
End if 

// If we don't have a valid pointer, use the Current form table (if there is one).
//   A preemptive process has no form.
If ((Is nil pointer($table_ptr)) && (Not(Fnd_Shell_IsPreemptive)))
	//%T-
	$table_ptr:=Current form table
	//%T+
End if 

// If we still don't have a valid pointer, use the triggger table (if there is one).
If (Is nil pointer($table_ptr))
	If (Trigger level>0)
		TRIGGER PROPERTIES(Trigger level; $event_i; $table_i; $record_i)
		$table_ptr:=Table($table_i)
	End if 
End if 

Fnd.Gen.CurrentTable_ptr:=$table_ptr

$currentTable_ptr:=$table_ptr
