//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_TableName (->table) --> Text

// Returns the virtual table name of the specified table.

// Access: Shared

// Parameters: 
//   $table_ptr : Pointer : A pointer to a table

// Returns: 
//   $tableName_t : Text : The virtual table name

// Created by Dave Batton on Sep 8, 2003
// Modified by Dave Batton on Jan 24, 2004
//   Now returns virtual table names.
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)->$tableName_t : Text

var $entry_o : Object

Fnd_VS_Init

$tableName_t:=""

If (Is table number valid(Table($table_ptr)))
	$entry_o:=Fnd_VS_TableEntry(Table($table_ptr))
	If ($entry_o#Null)
		$tableName_t:=String($entry_o.name)
	Else
		$tableName_t:=Table name($table_ptr)  // Just in case.
	End if
End if
