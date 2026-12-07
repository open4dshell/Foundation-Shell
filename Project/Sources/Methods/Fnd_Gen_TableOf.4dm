//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_TableOf (table pointer) --> field pointer

//  Returns a pointer to the table that the field passed in belongs to

// Access: Shared

// Parameters: 
//   $field_ptr : Pointer : A field Pointer

// Returns: 
//   $table_ptr : Pointer : The table the field belongs to

// Created by Doug Hall(20030317)

// ----------------------------------------------------

#DECLARE($field_ptr : Pointer)->$table_ptr : Pointer

$table_ptr:=Table(Table($field_ptr))