//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_PickOutputColumns

// This routine automatically selects some columns to display in the output form
//   in case the developer hasn't specified any in the Fnd_aa_Out_DisplayTable hook.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Feb 8, 2005
// Mod by Wayne Stewart, (2022-04-19) - Basically a total rewrite
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


var $tableNumber_i; $fieldNumber_i; $type_i; $fieldCount_i : Integer
var $field_ptr : Pointer

$tableNumber_i:=Fnd.out.currentTable

// First add any alpha fields to the list. They tend to be the most interesting.

$fieldCount_i:=Fnd_Shell_CommandWrapper("Get last field number"; $tableNumber_i)

For ($fieldNumber_i; 1; $fieldCount_i)
	If (Is field number valid($tableNumber_i; $fieldNumber_i))
		If (Fnd.out.lbox.columns.length<Fnd.out.maxColumns)  // We don't have too many yet
			If ($fieldNumber_i#Fnd.out.recordIDField)  // Don't add the primary key
				$field_ptr:=Field($tableNumber_i; $fieldNumber_i)
				$type_i:=Type($field_ptr->)
				If ($type_i=Is alpha field)
					Fnd_Out_AddField($field_ptr)
					If (Fnd.out.lbox.columns.length>=Fnd.out.maxColumns)
						$fieldNumber_i:=MAXINT-1  // Exit this loop.
					End if 
				End if 
			End if 
		End if 
	End if 
End for 

If (Fnd.out.lbox.columns.length<Fnd.out.maxColumns)  // If we don't have enough fields yet, try some other small field types.
	// Notice we don't pick a longint if it's the first field, since that's probably the ID field.
	For ($fieldNumber_i; 1; $fieldCount_i)
		If (Is field number valid($tableNumber_i; $fieldNumber_i))
			If (Fnd.out.lbox.columns.length<Fnd.out.maxColumns)  // We don't have too many yet
				If ($fieldNumber_i#Fnd.out.recordIDField)  // Don't add the primary key
					$field_ptr:=Field($tableNumber_i; $fieldNumber_i)
					$type_i:=Type($field_ptr->)
					If (($type_i=Is date)\
						 | ($type_i=Is time)\
						 | ($type_i=Is longint)\
						 | ($type_i=Is integer)\
						 | ($type_i=Is real)\
						 | ($type_i=Is boolean))
						Fnd_Out_AddField($field_ptr)
						If (Fnd.out.lbox.columns.length>=Fnd.out.maxColumns)
							$fieldNumber_i:=MAXINT-1  // Exit this loop.
						End if 
					End if 
				End if 
			End if 
		End if 
	End for 
End if 

If (Fnd.out.lbox.columns.length<Fnd.out.maxColumns)  // If we don't have enough fields yet, try some other small field types.
	// Notice we don't pick a longint if it's the first field, since that's probably the ID field.
	For ($fieldNumber_i; 1; $fieldCount_i)
		If (Is field number valid($tableNumber_i; $fieldNumber_i))
			If (Fnd.out.lbox.columns.length<Fnd.out.maxColumns)  // We don't have too many yet
				If ($fieldNumber_i#Fnd.out.recordIDField)  // Don't add the primary key
					$field_ptr:=Field($tableNumber_i; $fieldNumber_i)
					$type_i:=Type($field_ptr->)
					If ($type_i=Is text)
						Fnd_Out_AddField($field_ptr)
						$fieldNumber_i:=MAXINT-1  // Exit the loop once we find one.
					End if 
				End if 
			End if 
		End if 
	End for 
End if 

