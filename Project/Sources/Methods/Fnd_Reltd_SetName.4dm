//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reltd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reltd_SetName (table pointer) --> text

// Returns the special Related Set Name for table ($1)

// Access: Shared

// Parameters: 
//   $table_ptr : pointer : Pointer to a table

// Returns: 
//   $setName_t : text : Set Name

// Created by Doug Hall (20030317)
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)->$setName_t : Text

$setName_t:="<>sR"+Table name($table_ptr)
