//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_SetFields (->table {; ->field {; ->field ...}})

// Chooses the fields the Select dialog shows as columns for a table, in the order given.
//   Every field must belong to the table. Call it before Fnd_Slct_Record; the setting
//   lasts for the process. Without it, the dialog shows the first two fields after the
//   primary key. Passing only the table goes back to that default.

// Access: Shared

// Parameters:
//   $1 : Pointer : The table the user chooses a record from
//   $2..N : Pointer : The fields to show, as many as wanted

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

// ==== BEGIN COMPILER DECLARATION BLOCK
// ---- 4D 20 R3 and later
//#DECLARE($table_ptr : Pointer; ... : Pointer)
// ---- 4D 20 R2 and earlier
C_POINTER(${1})
var $table_ptr : Pointer
$table_ptr:=$1
// ==== END COMPILER DECLARATION BLOCK

var $numberOfParameters_i; $tableNum_i; $i : Integer
var $field_ptr : Pointer
var $fields_c : Collection

Fnd_Slct_Init

$numberOfParameters_i:=Count parameters

If (($numberOfParameters_i=0) || (Is nil pointer($table_ptr)))
	Fnd_Gen_BugAlert("Fnd_Slct_SetFields"; "Pass the table, then the fields to show.")

Else
	$tableNum_i:=Table($table_ptr)
	$fields_c:=New collection

	For ($i; 2; $numberOfParameters_i)
		$field_ptr:=${$i}
		Case of
			: (Is nil pointer($field_ptr))
				Fnd_Gen_BugAlert("Fnd_Slct_SetFields"; "Parameter "+String($i)+" is not a pointer to a field.")
			: (Table($field_ptr)#$tableNum_i)
				Fnd_Gen_BugAlert("Fnd_Slct_SetFields"; "The field passed as parameter "+String($i)+" is not in the table "+Table name($tableNum_i)+".")
			Else
				$fields_c.push($field_ptr)
		End case
	End for

	If ($fields_c.length=0)
		OB REMOVE(Fnd.Slct.fields; String($tableNum_i))  // Back to the default fields
	Else
		Fnd.Slct.fields[String($tableNum_i)]:=$fields_c
	End if
End if
