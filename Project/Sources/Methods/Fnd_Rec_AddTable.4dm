//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Rec","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Rec_AddTable (->table{; position})

// Loads the visible fields for the current form's table
//   into the Fnd.Rec collections.

// Access: Private

// Parameters: 
//   $inField_ptr : Pointer : A pointer to the table to add
//   $inPosition_i : Longint : The position in which to add the item (optional)

// Returns: Nothing

// Created by Dave Batton on Jun 25, 2003
// Modified by Gary Boudreaux on Dec 8, 2008
//   Added check for valid field numbers so that deleted fields are excluded
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inField_ptr : Pointer; $inPosition_i : Integer)

var $field_ptr : Pointer
var $tableNumber_i; $fieldNumber_i; $position_i; $fieldType_i; $fieldLength_i; $lastFieldNumber_i : Integer
var $fieldIndexed_b; $fieldUnique_b; $fieldInvisible_b : Boolean

$field_ptr:=$inField_ptr

If (Count parameters>=2)
	$position_i:=$inPosition_i
Else 
	$position_i:=MAXLONG
End if 

Fnd_Rec_Init

Case of 
	: ($position_i<1)
		$position_i:=1
	: ($position_i>(Fnd.Rec.Fields_c.length+1))
		$position_i:=Fnd.Rec.Fields_c.length+1
End case 

If (Not(Is nil pointer($field_ptr)))
	$tableNumber_i:=Table($field_ptr)
	
	$lastFieldNumber_i:=Fnd_Shell_CommandWrapper("Get last field number"; $field_ptr)
	
	For ($fieldNumber_i; 1; $lastFieldNumber_i)
		If (Is field number valid($tableNumber_I; $fieldNumber_i))  //GB20081208 - check to exclude deleted fields
			$field_ptr:=Field($tableNumber_i; $fieldNumber_i)
			GET FIELD PROPERTIES($field_ptr; $fieldType_i; $fieldLength_i; $fieldIndexed_b; $fieldUnique_b; $fieldInvisible_b)
			
			If (Not($fieldInvisible_b))
				If (($fieldType_i#Is picture) & ($fieldType_i#Is subtable) & ($fieldType_i#Is BLOB))
					Fnd_Rec_AddItem($position_i; ""; ""; $field_ptr)
					$position_i:=$position_i+1
				End if 
			End if 
		End if 
	End for 
End if 