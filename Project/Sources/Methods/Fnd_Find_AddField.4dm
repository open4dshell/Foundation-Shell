//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_AddField (->field{; position})

// Lets the developer add a field to the search dialog.  If a position isn't
//   specified, the field is added to the end of the list.

// Access: Shared

// Parameters:
//   $field_ptr : Pointer : A pointer to the field to add
//   $inPosition_i : Longint : The position in which to add the item (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 20, 2003
// Modified by Doug Hall on Feb 7, 2023 to include a field's table name, if not the current table.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($field_ptr : Pointer; $inPosition_i : Integer)

var $position_i : Integer

var $FieldTable_ptr : Pointer
var $tableName_t; $fieldName_t : Text

If (Count parameters>=2)
	$position_i:=$inPosition_i
Else 
	$position_i:=MAXLONG
End if 

// JDH 20230207: Include the field's table name, if the field
// is not in the current table, or it's already in the name of the field.

$FieldTable_ptr:=Fnd_Gen_TableOf($field_ptr)
If ($FieldTable_ptr#Fnd_Gen_CurrentTable)
	
	$tableName_t:=Fnd_VS_TableName($FieldTable_ptr)
	$fieldName_t:=Fnd_VS_FieldName($field_ptr)
	// Don't duplicate the table name, if already there!
	If (Position($tableName_t; $fieldName_t)>0)
		Fnd_Find_AddItem($position_i; ""; ""; $field_ptr)
	Else 
		Fnd_Find_AddItem($position_i; $tableName_t+" "+$fieldName_t; ""; $field_ptr)
	End if 
Else 
	Fnd_Find_AddItem($position_i; ""; ""; $field_ptr)
End if 