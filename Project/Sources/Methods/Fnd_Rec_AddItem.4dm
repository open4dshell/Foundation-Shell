//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Rec","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Rec_AddItem (position; label; method{; ->field{; type}})

// Called by the protected "Fnd_Rec_Add" routines to add stuff to the collections on Fnd.Rec.
// If the label is blank, the field name will be used.

// Access: Private

// Parameters: 
//   $inPosition_i : Position : The position
//   $label_t : Text : The label
//   $method_t : Text : The method
//   $inField_ptr : Pointer : The field (optional)
//   $inFieldType_i : Longint : The field's type (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 20, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inPosition_i : Integer; $label_t : Text; $method_t : Text; $inField_ptr : Pointer; $inFieldType_i : Integer)

var $position_i; $fieldType_i; $fieldLength_i : Integer
var $fieldIndexed_b : Boolean

Fnd_Rec_Init

$position_i:=$inPosition_i
Fnd.Rec.FieldName_t:=$label_t
Fnd.Rec.Field_ptr:=Null  // Otherwise the field will be nil, which is okay.
$fieldType_i:=0

If (Count parameters>=4)
	Fnd.Rec.Field_ptr:=$inField_ptr
	If (Fnd.Rec.FieldName_t="")
		Fnd.Rec.FieldName_t:=Fnd_VS_FieldName($inField_ptr)
	End if 
	
	If (Count parameters>=5)
		$fieldType_i:=$inFieldType_i
	Else 
		GET FIELD PROPERTIES($inField_ptr; $fieldType_i; $fieldLength_i; $fieldIndexed_b)
	End if 
End if 

Case of 
	: ($position_i<1)
		$position_i:=1
	: ($position_i>(Fnd.Rec.Fields_c.length+1))
		$position_i:=Fnd.Rec.Fields_c.length+1
End case 

Fnd.Rec.FieldNames_c.insert($position_i-1; Fnd.Rec.FieldName_t)  // The collections are 0-based.
Fnd.Rec.Fields_c.insert($position_i-1; Fnd.Rec.Field_ptr)
Fnd.Rec.FieldTypes_c.insert($position_i-1; $fieldType_i)
