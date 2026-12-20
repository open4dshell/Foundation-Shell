//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_SetFields (->table {; field {; field ...}})

// Shorthand for Fnd_Slct_Table followed by Fnd_Slct_AddField for each field: it
//   chooses the columns the next Select dialog shows, in the order given. Each field is a
//   pointer to a field of the table, a pointer to a field of another table reached through
//   its one to-one relation, or an attribute path as text. Call it before
//   Fnd_Slct_Record, which forgets the columns when the dialog closes. Without any,
//   the dialog shows the first two fields after the primary key. Passing only the table
//   goes back to that default.

// Access: Shared

// Parameters:
//   $1 : Pointer : The table the user chooses a record from
//   $2..N : Variant : The fields to show: pointers or attribute paths, as many as wanted

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// Wayne Stewart (Claude), 2026-12-15 - Now shorthand for Fnd_Slct_Table and Fnd_Slct_AddField; the fields may be paths or fields of related tables
// ----------------------------------------------------

// ==== BEGIN COMPILER DECLARATION BLOCK
// ---- 4D 20 R3 and later
#DECLARE($table_ptr : Pointer;  ...  : Variant)
// ---- 4D 20 R2 and earlier
//C_POINTER($1)
//C_VARIANT(${2})
//var $table_ptr : Pointer
//$table_ptr:=$1
// ==== END COMPILER DECLARATION BLOCK

var $numberOfParameters_i; $i : Integer

$numberOfParameters_i:=Count parameters

If (($numberOfParameters_i=0) || (Is nil pointer($table_ptr)))
	Fnd_Gen_BugAlert("Fnd_Slct_SetFields"; "Pass the table, then the fields to show.")
	
Else 
	Fnd_Slct_Table($table_ptr)
	For ($i; 2; $numberOfParameters_i)
		Fnd_Slct_AddField(${$i})
	End for 
End if 
