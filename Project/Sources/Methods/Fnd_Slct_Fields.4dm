//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Fields ($table_ptr : Pointer) --> $fields_c : Collection

// The fields the Select dialog shows for the table: those the host chose with
//   Fnd_Slct_SetFields, or else the first two visible fields after the primary key
//   whose type a list can show (a picture is never chosen by default).

// Access: Private

// Parameters:
//   $table_ptr : Pointer : The table

// Returns:
//   $fields_c : Collection : Field pointers, in column order

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)->$fields_c : Collection

var $primaryKey_t; $class_t : Text
var $tableNum_i; $primaryNumber_i; $i; $type_i; $length_i; $lastField_i : Integer
var $indexed_b; $unique_b; $invisible_b : Boolean

Fnd_Slct_Init

$tableNum_i:=Table($table_ptr)

If (Fnd.Slct.fields[String($tableNum_i)]#Null)
	$fields_c:=Fnd.Slct.fields[String($tableNum_i)].copy()

Else
	$fields_c:=New collection

	$class_t:=Table name($tableNum_i)
	$primaryNumber_i:=1  // Without a primary key, the first field is taken to be the ID
	$primaryKey_t:=String(ds[$class_t].getInfo().primaryKey)
	If ($primaryKey_t#"")
		$primaryNumber_i:=Num(ds[$class_t][$primaryKey_t].fieldNumber)
	End if

	$lastField_i:=Fnd_Shell_CommandWrapper("Get last field number"; $tableNum_i)  // Renamed in 20 R10

	For ($i; 1; $lastField_i)
		If (($fields_c.length<2) && ($i#$primaryNumber_i) && Is field number valid($tableNum_i; $i))
			GET FIELD PROPERTIES($tableNum_i; $i; $type_i; $length_i; $indexed_b; $unique_b; $invisible_b)
			If ((Not($invisible_b)) && (($type_i=Is alpha field) | ($type_i=Is text) | ($type_i=Is integer) | ($type_i=Is longint) | ($type_i=Is real) | ($type_i=Is boolean) | ($type_i=Is date) | ($type_i=Is time)))
				$fields_c.push(Field($tableNum_i; $i))
			End if
		End if
	End for
End if
