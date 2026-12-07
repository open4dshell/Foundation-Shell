//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_TableName (->table) --> Text

// Returns the virtual table name if the Fnd_VS component is available.
//   Otherwise the 4D table name is returned.

// Access: Private

// Parameters: 
//   $table_ptr : Pointer : A table

// Returns: 
//   $tableName_t : Text : The table name to display

// Created by Dave Batton on Feb 28, 2006
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)->$tableName_t : Text

$tableName_t:=Fnd_VS_TableName($table_ptr)
