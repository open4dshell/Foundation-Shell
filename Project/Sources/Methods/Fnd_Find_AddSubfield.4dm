//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_AddSubfield (->subfield; field type{; position})

// Lets the developer add a subfield to the Find dialog.  The field type
//   must be specified because we can't procedurally determine this like we
//   can for fields.  If a position isn't specified, the field is added to the end
//   of the list.

// Access: Shared

// Parameters: 
//   $field_ptr : Pointer : A pointer to the field to add
//   $fieldType_i : Longint : The type of the subfield
//   $inPosition_i : Longint : The position in which to add the item (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 20, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($field_ptr : Pointer; $fieldType_i : Integer; $inPosition_i : Integer)

var $position_i : Integer


If (Count parameters>=3)
	$position_i:=$inPosition_i
Else 
	$position_i:=MAXLONG
End if 

Fnd_Find_AddItem($position_i; ""; ""; $field_ptr; $fieldType_i)