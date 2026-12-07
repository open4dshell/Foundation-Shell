//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reltd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reltd_GetManyKeys (table pointer; array pointer) --> integer

// Fills array $2-> with the primary keys of related many tables to table $1->
// Returns the number of related many associations for table $1->

// Access: Shared

// Parameters: 
//   $table_ptr : Pointer : Table Pointer
//   $primaryKeysArray_ptr : Pointer : Primary keys of related many tables

// Returns: 
//   $numberOfRelatedManyTables_i : Integer : the number of related many associations

// Created by Doug Hall (2003-06-17)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $primaryKeysArray_ptr : Pointer)->$numberOfRelatedManyTables_i : Integer




$numberOfRelatedManyTables_i:=Fnd_Reltd_Pointers("many"; Table($table_ptr); $primaryKeysArray_ptr)
