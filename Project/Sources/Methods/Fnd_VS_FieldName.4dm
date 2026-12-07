//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_FieldName (->field) --> Text

// Returns the virtual field name of the specified field.

// Access: Shared

// Parameters: 
//   $field_ptr : Pointer : A pointer to a field

// Returns: 
//   $0 : Text : The virtual field name

// Created by Dave Batton on Sep 8, 2003
// Modified by Dave Batton on Jan 24, 2004
//   Now returns virtual field names.
// WBS 30 NOV 2024: Swap to Var and Declare
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($field_ptr : Pointer) : Text

var $fieldName_t : Text
var $fieldNumber_i; $tableNumber_i : Integer
var $entry_o; $field_o : Object

Fnd_VS_Init

$fieldName_t:=""
$fieldNumber_i:=Field($field_ptr)
$tableNumber_i:=Table($field_ptr)

If (Is table number valid($tableNumber_i))
	If (Is field number valid($tableNumber_i; $fieldNumber_i))
		$fieldName_t:=Field name($field_ptr)  // The default value.

		$entry_o:=Fnd_VS_TableEntry($tableNumber_i)
		If ($entry_o#Null)
			$field_o:=$entry_o.fields.query("number = :1"; $fieldNumber_i).first()
			If ($field_o#Null)
				$fieldName_t:=String($field_o.name)
			End if
		End if
	End if
End if

return $fieldName_t
