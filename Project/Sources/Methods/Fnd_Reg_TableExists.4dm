//%attributes = {"invisible":true,"folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_TableExists --> Boolean

// True when the host database has a table named Fnd_Reg.

// Access: Private

// Parameters: None

// Returns:
//   $exists_b : Boolean : True if the host has a [Fnd_Reg] table

// Created by Wayne Stewart (Claude) on 2026-10-27
// ----------------------------------------------------

#DECLARE()->$exists_b : Boolean

var $table_i; $lastTable_i : Integer

$lastTable_i:=Fnd_Shell_CommandWrapper("Get last table number")

For ($table_i; 1; $lastTable_i)

	If (Is table number valid($table_i))

		If (Table name($table_i)="Fnd_Reg")
			$exists_b:=True
		End if

	End if

End for
