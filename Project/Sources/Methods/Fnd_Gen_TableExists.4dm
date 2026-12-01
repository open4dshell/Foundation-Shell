//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_TableExists --> Boolean

// True when the host database has a table with the given name.

// Access: Private

// Parameters:
//   $tableName_t : Text : The table name, without brackets

// Returns:
//   $exists_b : Boolean : True if the host has that table

// Created by Wayne Stewart (Claude) on 2026-11-14
// ----------------------------------------------------

#DECLARE($tableName_t : Text)->$exists_b : Boolean

var $table_i; $lastTable_i : Integer

$lastTable_i:=Fnd_Shell_CommandWrapper("Get last table number")

For ($table_i; 1; $lastTable_i)

	If (Is table number valid($table_i))

		If (Table name($table_i)=$tableName_t)
			$exists_b:=True
		End if

	End if

End for
