//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reltd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reltd_GetOneKeys (table pointer; array pointer) --> integer

// Description
//   Fills array $2-> with the foreign keys (source of related One relations) for table $1->
//   Returns the number of related one associations for table $1->.

// Access: Shared

// Parameters: 
//   $table_ptr : Pointer : Table Pointer
//   $RelatedOneKeysArray_ptr : Pointer : Relating keys of related one tables

// Returns: 
//   $numberOfRelatedOneTables_i : Integer : the number of related one associations

// Created by Doug Hall (20030617)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $RelatedOneKeysArray_ptr : Pointer)->$numberOfRelatedOneTables_i : Integer




$numberOfRelatedOneTables_i:=Fnd_Reltd_Pointers("one"; Table($table_ptr); $RelatedOneKeysArray_ptr)


