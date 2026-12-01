//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_ParentKey ($state_o : Object) --> $key_o : Object

// Where a new row's link to the form's current record goes: the children's field that
//   relates to the parent's primary key, and the parent's key value. Null when rows
//   cannot be added here: a self-join, a relation path of more than one step, or no
//   such field. The value may be 0 or empty on a new parent whose key is not assigned.

// Access: Private

// Parameters:
//   $state_o : Object : The list's state

// Returns:
//   $key_o : Object : field (the child's field number) and value, or Null

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($state_o : Object)->$key_o : Object

var $parentClass_t : Text
var $parentTable_i; $primaryField_i; $field_i; $oneTable_i; $oneField_i; $i; $lastField_i : Integer
var $table_ptr : Pointer

If (Num($state_o.parentTable)>0)
	$table_ptr:=Table(Num($state_o.parentTable))  // The input form's table
End if

If ((Not(Is nil pointer($table_ptr))) && (Not(Bool($state_o.selfJoin))) && (Position("."; String($state_o.relation))=0))
	$parentTable_i:=Table($table_ptr)
	$parentClass_t:=Table name($table_ptr)
	$primaryField_i:=ds[$parentClass_t][ds[$parentClass_t].getInfo().primaryKey].fieldNumber

	$lastField_i:=Fnd_Shell_CommandWrapper("Get last field number"; Num($state_o.tableNum))  // Renamed in 20 R10
	For ($i; 1; $lastField_i)
		If (($field_i=0) && (Is field number valid(Num($state_o.tableNum); $i)))
			GET RELATION PROPERTIES(Num($state_o.tableNum); $i; $oneTable_i; $oneField_i)
			If (($oneTable_i=$parentTable_i) && ($oneField_i=$primaryField_i))
				$field_i:=$i
			End if
		End if
	End for

	If ($field_i>0)
		$key_o:=New object("field"; $field_i; "value"; Field($parentTable_i; $primaryField_i)->)
	End if
End if
