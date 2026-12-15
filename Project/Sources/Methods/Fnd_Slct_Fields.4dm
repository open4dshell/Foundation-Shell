//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Fields ($table_ptr : Pointer) --> $columns_c : Collection

// The columns the Select dialog shows for the table: those the host declared with
//   Fnd_Slct_Table and Fnd_Slct_AddField (or Fnd_Slct_SetFields) for this table, or else
//   the first two visible fields after the primary key whose type a list can show (a
//   picture is never chosen by default).

// Access: Private

// Parameters:
//   $table_ptr : Pointer : The table

// Returns:
//   $columns_c : Collection : Objects in column order: field (a pointer, path or fo_* object) and given (the width, header, alignment and format asked for)

// Created by Wayne Stewart (Claude) on 2026-12-14
// Wayne Stewart (Claude), 2026-12-15 - Returns column definitions from the pending Fnd_Slct_Table definition
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)->$columns_c : Collection

var $primaryKey_t; $class_t : Text
var $column_o : Object
var $tableNum_i; $primaryNumber_i; $i; $type_i; $length_i; $lastField_i : Integer
var $indexed_b; $unique_b; $invisible_b : Boolean

Fnd_Slct_Init

$tableNum_i:=Table($table_ptr)

$columns_c:=New collection

If ((Fnd.Slct.tableNum=$tableNum_i) && (Fnd.Slct.columns.length>0))
	For each ($column_o; Fnd.Slct.columns)
		$columns_c.push(New object("field"; $column_o.field; "given"; OB Copy($column_o.given)))
	End for each

Else
	$class_t:=Table name($tableNum_i)
	$primaryNumber_i:=1  // Without a primary key, the first field is taken to be the ID
	$primaryKey_t:=String(ds[$class_t].getInfo().primaryKey)
	If ($primaryKey_t#"")
		$primaryNumber_i:=Num(ds[$class_t][$primaryKey_t].fieldNumber)
	End if

	$lastField_i:=Fnd_Shell_CommandWrapper("Get last field number"; $tableNum_i)  // Renamed in 20 R10

	For ($i; 1; $lastField_i)
		If (($columns_c.length<2) && ($i#$primaryNumber_i) && Is field number valid($tableNum_i; $i))
			GET FIELD PROPERTIES($tableNum_i; $i; $type_i; $length_i; $indexed_b; $unique_b; $invisible_b)
			If ((Not($invisible_b)) && (($type_i=Is alpha field) | ($type_i=Is text) | ($type_i=Is integer) | ($type_i=Is longint) | ($type_i=Is real) | ($type_i=Is boolean) | ($type_i=Is date) | ($type_i=Is time)))
				$columns_c.push(New object("field"; Field($tableNum_i; $i); "given"; New object))
			End if
		End if
	End for
End if
