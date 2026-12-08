//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_SetFieldTitle (->field; title)

// Allows the developer to set a virtual field title for a single field.

// Access: Shared

// Parameters: 
//   $field_ptr : Pointer : The field to rename
//   $title_t : Text : The virtual title

// Returns: None

// Created by Dave Batton on Jan 24, 2004
// Modified by Gary Boudreaux on Dec 8, 2008
//   Initialized $tableNumber_i and tested for valid $fieldNumber_i
// Modified by: Walt Nelson (2/11/10) - added * to SET FIELD TITLES
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($field_ptr : Pointer; $title_t : Text)

var $tableNumber_i; $fieldNumber_i : Integer
var $entry_o; $field_o : Object

Fnd_VS_Init

$tableNumber_i:=Table($field_ptr)  //GB20081208 - initialized $tableNumber_i
$fieldNumber_i:=Field($field_ptr)

If (Is table number valid($tableNumber_i))
	If (Is field number valid($tableNumber_i; $fieldNumber_i))  //GB20081208 - check $fieldNumber_i
		$entry_o:=Fnd_VS_TableEntry($tableNumber_i)
		If ($entry_o#Null)
			$field_o:=$entry_o.fields.query("number = :1"; $fieldNumber_i).first()
			If ($field_o#Null)
				Use (Storage.Fnd.VS)
					$field_o.name:=$title_t
				End use 
			End if 
		End if 
		
		Fnd_VS_ApplyFieldTitles($tableNumber_i)
	End if 
End if 
