//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_GetFields (->table; ->pointer array{; ->text array})

// Returns in the passed arrays the pointers to and the field names of all
//   of the visible fields for the specified table.

// Access: Shared

// Parameters: 
//   $table_ptr : Pointer : A pointer to a table
//   $fieldPtrsArray_ptr : Pointer : A pointer to a pointer array to receive the field pointers
//   $fieldNamesArray_ptr : Pointer : A pointer to a text array to receive the field names (optional)

// Returns: Nothing

// Created by Dave Batton on Sep 2, 2003
// Modified by Dave Batton on Jan 24, 2004
//   Now returns virtual table names.
// Modified by Gary Boudreaux on Dec 2, 2008
//   Corrected typing of $indexed_b and $unique_b
// WBS 30 NOV 2024: Swap to Var and Declare
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $fieldPtrsArray_ptr : Pointer; $fieldNamesArray_ptr : Pointer)

var $field_ptr : Pointer
var $tableNumber_i; $fieldNumber_i; $type_i; $length_i; $element_i; $lastFieldNumber_i : Integer
//GB20081202 - moved $indexed_b and $unique_b declarations from C_LONGINT to C_BOOLEAN
var $invisible_b; $indexed_b; $unique_b : Boolean

$table_ptr:=$table_ptr
$fieldPtrsArray_ptr:=$fieldPtrsArray_ptr

If (Count parameters>=3)
	$fieldNamesArray_ptr:=$fieldNamesArray_ptr
	ARRAY TEXT($fieldNamesArray_ptr->; 0)
End if 

$tableNumber_i:=Table($table_ptr)

If (Is table number valid($tableNumber_i))
	$lastFieldNumber_i:=Fnd_Shell_CommandWrapper("Get last field number"; $table_ptr)
	
	For ($fieldNumber_i; 1; $lastFieldNumber_i)
		If (Is field number valid($tableNumber_i; $fieldNumber_i))
			GET FIELD PROPERTIES($tableNumber_i; $fieldNumber_i; $type_i; $length_i; $indexed_b; $unique_b; $invisible_b)
			If (Not($invisible_b))  // Include only visible fields.
				$element_i:=Size of array($fieldPtrsArray_ptr->)+1
				INSERT IN ARRAY($fieldPtrsArray_ptr->; $element_i)
				$fieldPtrsArray_ptr->{$element_i}:=Field($tableNumber_i; $fieldNumber_i)
				If (Count parameters>=3)
					INSERT IN ARRAY($fieldNamesArray_ptr->; $element_i)
					$field_ptr:=Field($tableNumber_i; $fieldNumber_i)
					$fieldNamesArray_ptr->{$element_i}:=Fnd_VS_FieldName($field_ptr)
				End if 
			End if 
		End if 
	End for 
End if 